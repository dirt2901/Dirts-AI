@echo off
rem ===========================================================================
rem  enter-prompt.bat
rem
rem  Windows launcher for enter-prompt.py. It finds a Python 3 interpreter and
rem  runs the script from this folder. Flags you pass after the file name are
rem  forwarded.
rem
rem  The script asks which model size to run (large, small or tiny; tiny is the
rem  default), then starts the matching launcher in this folder:
rem    enter-prompt-large-models-spreadsheet-unload.bat
rem    enter-prompt-small-models-spreadsheet-unload.bat
rem    enter-prompt-tiny-models-spreadsheet-unload.bat
rem  The tier launcher keeps the console, so its own prompts work as usual.
rem
rem  Examples:
rem    enter-prompt.bat
rem    enter-prompt.bat large
rem ===========================================================================
setlocal

if not exist "%~dp0enter-prompt.py" (
  echo Missing script: %~dp0enter-prompt.py
  set "CODE=1"
  goto :finish
)

set "PY="
py -3 -c "import sys" >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python -c "import sys" >nul 2>&1
  if not errorlevel 1 set "PY=python"
)
if not defined PY (
  echo Python 3 not found on PATH. Install it from https://python.org and try again.
  set "CODE=1"
  goto :finish
)

%PY% "%~dp0enter-prompt.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
