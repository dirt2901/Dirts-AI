@echo off
rem ===========================================================================
rem  trim-models.bat  <limit>
rem
rem  Windows launcher for trim-models.py. It finds a Python 3 interpreter and
rem  runs the script from this folder. Flags you pass after the file name are
rem  forwarded.
rem
rem  The script uninstalls installed models whose parameter count is above the
rem  limit (8 or 8b = 8 billion, 500m = 500 million). Run it with no limit and
rem  it asks for one; it lists the models and asks before removing anything.
rem
rem  Examples:
rem    trim-models.bat
rem    trim-models.bat 8 --dry-run
rem    trim-models.bat 8b --yes
rem ===========================================================================
setlocal

if not exist "%~dp0trim-models.py" (
  echo Missing script: %~dp0trim-models.py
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

%PY% "%~dp0trim-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
