@echo off
rem ===========================================================================
rem  monthly-ollama-update.bat
rem
rem  Windows launcher for monthly-ollama-update.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script asks for a download size in gigabytes (default 1G), runs the
rem  monthly catalog pull when last-ollama-pull.txt says it is due, then runs
rem  ollama-clean-models, ollama-dont-have, ollama-sorted,
rem  pull-ollama-models (with the size you entered), update-model-lists and
rem  verify-ollama-models.
rem
rem  Examples:
rem    monthly-ollama-update.bat
rem    monthly-ollama-update.bat 10
rem    monthly-ollama-update.bat --force
rem ===========================================================================
setlocal

if not exist "%~dp0monthly-ollama-update.py" (
  echo Missing script: %~dp0monthly-ollama-update.py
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

%PY% "%~dp0monthly-ollama-update.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
