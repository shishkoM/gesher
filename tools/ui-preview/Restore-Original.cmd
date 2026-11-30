@echo off
setlocal
echo Close Gesher Control Center before restoring the original UI.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-preview.ps1" -Restore
set "status=%errorlevel%"
if not "%status%"=="0" echo Restore failed. Read the message above.
pause
exit /b %status%
