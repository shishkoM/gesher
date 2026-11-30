@echo off
setlocal
echo Opening the Android Settings preview with visible diagnostics...
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0open-preview.ps1"
set "status=%errorlevel%"
if not "%status%"=="0" echo Launch failed. Copy the error above or send the diagnostic log.
pause
exit /b %status%
