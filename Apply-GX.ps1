param([switch]$Launch, [switch]$Background, [switch]$CheckOnly, [switch]$ApplyOnly)
$ErrorActionPreference = 'Stop'
$root = Join-Path $env:LOCALAPPDATA 'GXLauncher'
New-Item -ItemType Directory -Force $root | Out-Null
$stateFile = Join-Path $root 'current-build.json'
$patch = Join-Path $PSScriptRoot 'GX-Launcher.patch'
$sha256 = [Security.Cryptography.SHA256]::Create()
try {
    $patchHash = [BitConverter]::ToString($sha256.ComputeHash([IO.File]::ReadAllBytes($patch))).Replace('-', '')
} finally {
    $sha256.Dispose()
}
$active = if (Test-Path $stateFile) { Get-Content -Raw $stateFile | ConvertFrom-Json }
if ($Launch) {
    if (!$active -or !(Test-Path -LiteralPath $active.exe -PathType Leaf)) { throw 'Run Apply-GX.cmd once to build the launcher.' }
    Start-Process -FilePath $active.exe -WorkingDirectory (Split-Path $active.exe)
}
$mutex = New-Object Threading.Mutex($false,'Local\GXLauncherPatchUpdate')
try { $locked = $mutex.WaitOne(0) } catch [Threading.AbandonedMutexException] { $locked = $true }
if (!$locked) { $mutex.Dispose(); return }
function GitRun([string[]]$Arguments) {
    & git -c core.longpaths=true @Arguments
    if ($LASTEXITCODE) { throw "Git failed during $($Arguments[0]). See update.log." }
}
$log = Join-Path $root 'update.log'
try {
    $stamp = Join-Path $root 'last-release-check'
    if (($Launch -or $Background) -and (Test-Path $stamp) -and (Get-Item $stamp).LastWriteTime -gt (Get-Date).AddDays(-1)) { return }
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $release = Invoke-RestMethod 'https://api.github.com/repos/modrinth/code/releases/latest' -Headers @{'User-Agent'='GXLauncher-patch-updater'} -TimeoutSec 30
    $tag = [string]$release.tag_name
    if ($release.draft -or $release.prerelease -or $tag -notmatch '^v\d+\.\d+\.\d+$') { throw 'Expected a stable Modrinth app release.' }
    if ($CheckOnly) { Write-Output "Latest official release: $tag"; return }
    Set-Content -LiteralPath $stamp -Value $tag
    if ($active -and (Test-Path -LiteralPath $active.exe -PathType Leaf) -and $active.tag -eq $tag -and $active.patchHash -eq $patchHash -and !$ApplyOnly) { return }
    if ([version]$tag.Substring(1) -lt [version]'0.24.1') { throw 'This patch requires Modrinth v0.24.1 or newer.' }
    if ($active -and [version]$tag.Substring(1) -lt [version]$active.tag.Substring(1)) { throw 'Skipping a release older than the installed launcher.' }
    $src = Join-Path $root ("source-" + $tag + '-' + $patchHash.Substring(0,12))
    if (!(Test-Path (Join-Path $src '.git'))) {
        GitRun @('init',$src)
    }
    $revision = & git -C $src rev-parse --verify --quiet HEAD
    if (!$revision) {
        GitRun @('-C',$src,'fetch','--depth=1','https://github.com/modrinth/code.git',"refs/tags/$tag")
        GitRun @('-C',$src,'checkout','--detach','FETCH_HEAD')
    }
    $changes = & git -C $src status --porcelain
    if ($LASTEXITCODE) { throw 'Could not inspect checkout.' }
    if (!$changes) {
        GitRun @('-C',$src,'apply','--check','--binary',$patch)
        GitRun @('-C',$src,'apply','--binary',$patch)
    } else {
        GitRun @('-C',$src,'apply','--reverse','--check','--binary',$patch)
    }
    if ($ApplyOnly) { Write-Output "Verified patched source at $src"; return }
    if (!$env:CARGO_TARGET_DIR) { $env:CARGO_TARGET_DIR = Join-Path $root 'cargo-target' }
    $env:CARGO_PROFILE_DEV_DEBUG = '0'
    & (Join-Path $src 'customization/build.ps1') *> $log
    $exe = Join-Path $src 'customization/bin/GX/Nekkorinth.exe'
    if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'The build produced no executable.' }
    $pending = "$stateFile.new"
    @{tag=$tag; exe=$exe; patchHash=$patchHash} | ConvertTo-Json | Set-Content -LiteralPath $pending
    if (Test-Path $stateFile) { [IO.File]::Replace($pending,$stateFile,"$stateFile.previous") } else { [IO.File]::Move($pending,$stateFile) }
    $shortcutInstaller = Join-Path $PSScriptRoot 'Install-GXShortcuts.ps1'
    if (Test-Path -LiteralPath $shortcutInstaller -PathType Leaf) {
        & $shortcutInstaller
    }
    Write-Output "Updated to $tag. The next launch will use $exe."
} catch {
    Add-Content -LiteralPath $log -Value ("{0:u} {1}" -f (Get-Date), $_.Exception.Message)
    throw
} finally { $mutex.ReleaseMutex(); $mutex.Dispose() }
