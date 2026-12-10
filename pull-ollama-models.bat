@echo off
rem ===========================================================================
rem  pull-ollama-models.bat
rem
rem  Windows launcher for pull-ollama-models.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script asks for a download size in gigabytes (default 1G), then pulls
rem  the smallest models from results/ollama-sorted.csv that fit the budget
rem  and loads each one to check it works.
rem
rem  Examples:
rem    pull-ollama-models.bat
rem    pull-ollama-models.bat 10
rem    pull-ollama-models.bat --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0pull-ollama-models.py" (
  echo Missing script: %~dp0pull-ollama-models.py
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

%PY% "%~dp0pull-ollama-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
