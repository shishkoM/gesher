@echo off
setlocal
echo Close Gesher Control Center before applying the UI preview.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-preview.ps1"
set "status=%errorlevel%"
if not "%status%"=="0" echo Preview installation failed. Read the message above.
pause
exit /b %status%
