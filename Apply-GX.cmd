@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Apply-GX.ps1" %*
if errorlevel 1 exit /b %errorlevel%
if "%~1"=="" powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-GXShortcuts.ps1"
exit /b %errorlevel%
