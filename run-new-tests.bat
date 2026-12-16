@echo off
rem ===========================================================================
rem  run-new-tests.bat - Windows launcher for run-new-tests.py
rem
rem  Runs only the model/prompt tests that have not been tested yet. The plan
rem  is embedded in run-new-tests.py; regenerate it with make-tests.bat.
rem
rem  Examples:
rem    run-new-tests.bat --dry-run
rem    run-new-tests.bat
rem    run-new-tests.bat --yes
rem    run-new-tests.bat --only 17+25
rem ===========================================================================
setlocal
if not exist "%~dp0run-new-tests.py" (
  echo Missing script: %~dp0run-new-tests.py
  exit /b 1
)
set "PY="
py -3 -c "import sys" >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python -c "import sys" >nul 2>&1
  if not errorlevel 1 set "PY=python"
)
if not defined PY (
  echo Python 3 not found on PATH.
  exit /b 1
)
%PY% "%~dp0run-new-tests.py" %*
exit /b %ERRORLEVEL%
