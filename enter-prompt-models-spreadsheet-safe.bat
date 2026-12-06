@echo off
rem ===========================================================================
rem  enter-prompt-models-spreadsheet-safe.bat
rem
rem  Double-click launcher for enter-prompt-models-spreadsheet-safe.ps1.
rem
rem  This file deliberately does NOT accept, forward or expand command-line
rem  arguments. cmd.exe never touches the prompt or the model list, so nothing
rem  typed here can be re-parsed as a Windows command. The PowerShell script
rem  asks for the prompt itself and reads the model list as plain data.
rem
rem  To pass a prompt or model list, call the .ps1 directly:
rem    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0enter-prompt-models-spreadsheet-safe.ps1" -Prompt "your text"
rem ===========================================================================
setlocal
set "SCRIPT=%~dp0enter-prompt-models-spreadsheet-safe.ps1"

if not exist "%SCRIPT%" (
  echo Missing script: %SCRIPT%
  set "CODE=1"
  goto :finish
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
pause
exit /b %CODE%
