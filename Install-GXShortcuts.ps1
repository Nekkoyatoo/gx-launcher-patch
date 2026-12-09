$ErrorActionPreference = 'Stop'
$root = Join-Path $env:LOCALAPPDATA 'GXLauncher'
$active = Get-Content -Raw -LiteralPath (Join-Path $root 'current-build.json') | ConvertFrom-Json
if (!(Test-Path -LiteralPath $active.exe -PathType Leaf)) { throw 'Build the launcher with Apply-GX.cmd first.' }
$kit = Join-Path $root 'updater'
New-Item -ItemType Directory -Force $kit | Out-Null
foreach ($file in 'Apply-GX.ps1','GX-Launcher.patch') {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination (Join-Path $kit $file) -Force
}
$shell = New-Object -ComObject WScript.Shell
foreach ($folder in [Environment]::GetFolderPath('Desktop'),[Environment]::GetFolderPath('Programs')) {
    foreach ($name in 'GX Launcher','GX Modrinth','Modrinth Custom') {
        $path = Join-Path $folder "$name.lnk"
        if ($name -ne 'GX Launcher' -and !(Test-Path -LiteralPath $path)) { continue }
        $shortcut = $shell.CreateShortcut($path)
        $shortcut.TargetPath = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
        $shortcut.Arguments = '-NoProfile -WindowStyle Hidden -File "' + (Join-Path $kit 'Apply-GX.ps1') + '" -Launch'
        $shortcut.WorkingDirectory = $kit
        $shortcut.IconLocation = "$($active.exe),0"
        $shortcut.Save()
    }
}
