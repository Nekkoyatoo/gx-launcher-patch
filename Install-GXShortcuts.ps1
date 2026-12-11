$ErrorActionPreference = 'Stop'
$root = Join-Path $env:LOCALAPPDATA 'GXLauncher'
$active = Get-Content -Raw -LiteralPath (Join-Path $root 'current-build.json') | ConvertFrom-Json
if (!(Test-Path -LiteralPath $active.exe -PathType Leaf)) { throw 'Build the launcher with Apply-GX.cmd first.' }
$kit = Join-Path $root 'updater'
New-Item -ItemType Directory -Force $kit | Out-Null
foreach ($file in 'Apply-GX.ps1','GX-Launcher.patch','Install-GXShortcuts.ps1') {
    $source = Join-Path $PSScriptRoot $file
    $destination = Join-Path $kit $file
    if ([IO.Path]::GetFullPath($source) -ne [IO.Path]::GetFullPath($destination)) {
        Copy-Item -LiteralPath $source -Destination $destination -Force
    }
}
$shell = New-Object -ComObject WScript.Shell
foreach ($folder in [Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('Programs')) {
    $path = Join-Path $folder 'Nekkorinth.lnk'
    $shortcut = $shell.CreateShortcut($path)
    $shortcut.TargetPath = $active.exe
    $shortcut.Arguments = ''
    $shortcut.WorkingDirectory = Split-Path $active.exe
    $shortcut.IconLocation = "$($active.exe),0"
    $shortcut.Save()
    foreach ($oldName in 'GX Launcher','GX Modrinth','Modrinth Custom') {
        $oldPath = Join-Path $folder "$oldName.lnk"
        if (Test-Path -LiteralPath $oldPath) { Remove-Item -LiteralPath $oldPath }
    }
}
