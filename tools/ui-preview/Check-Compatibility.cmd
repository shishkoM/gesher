@echo off
setlocal
echo Checking installed Gesher runtime and full Android UI preview without changing files...
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0install-preview.ps1" -CheckOnly
set "status=%errorlevel%"
if not "%status%"=="0" echo Compatibility check failed. No files were changed.
pause
exit /b %status%
