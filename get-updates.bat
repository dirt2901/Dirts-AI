@echo off
rem ===========================================================================
rem  get-updates.bat  <size in GB>
rem
rem  Windows launcher for get-updates.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script runs today's model scripts in order: update the missing-models
rem  spreadsheet, rank it by size, pick what fits your budget, then pull and
rem  pre-load them.
rem
rem  Example:
rem    get-updates.bat 100 --dry-run
rem    get-updates.bat 50 --yes
rem ===========================================================================
setlocal

if not exist "%~dp0get-updates.py" (
  echo Missing script: %~dp0get-updates.py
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

%PY% "%~dp0get-updates.py" %*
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
