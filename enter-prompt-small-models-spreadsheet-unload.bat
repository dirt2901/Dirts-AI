@echo off
rem ===========================================================================
rem  enter-prompt-small-models-spreadsheet-unload.bat       (46 list entries)
rem
rem  Hardened replacement for the old cmd.exe version of this script.
rem
rem  What changed: cmd.exe no longer parses the prompt or the model list.
rem  This file only starts PowerShell with the tier list; the prompt is typed
rem  into PowerShell (Read-Host) and sent to Ollama as a JSON body. Nothing
rem  typed here can be re-parsed as a Windows command, and the model list in
rem  models-small.txt is matched against the installed inventory before use.
rem
rem  Arguments are deliberately NOT accepted or forwarded. For -Prompt, -Model
rem  or a different list, call the .ps1 directly:
rem    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0enter-prompt-models-spreadsheet-safe.ps1" -ListFile "%~dp0models-small.txt" -Prompt "your text"
rem ===========================================================================
setlocal
set "SCRIPT=%~dp0enter-prompt-models-spreadsheet-safe.ps1"
set "LIST=%~dp0models-small.txt"

if not exist "%SCRIPT%" (
  echo Missing script: %SCRIPT%
  set "CODE=1"
  goto :finish
)
if not exist "%LIST%" (
  echo Missing model list: %LIST%
  set "CODE=1"
  goto :finish
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -ListFile "%LIST%"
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
