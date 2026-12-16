@echo off
rem ===========================================================================
rem  make-tests.bat
rem
rem  Windows launcher for make-tests.py. Finds Python 3 and runs the script
rem  from this folder; flags after the file name are forwarded.
rem
rem  The script reads tested-matrix.csv, finds every installed model with a
rem  blank cell for an active prompt, and writes run-new-tests.py (+ its
rem  launchers) containing exactly those missing tests.
rem
rem  Examples:
rem    make-tests.bat
rem    make-tests.bat --dry-run
rem    make-tests.bat --matrix C:\path\tested-matrix.csv --out C:\path\run-new-tests.py
rem ===========================================================================
setlocal

if not exist "%~dp0make-tests.py" (
  echo Missing script: %~dp0make-tests.py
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

%PY% "%~dp0make-tests.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)

rem Keep the window open when started by double-clicking. NO_PAUSE=1 skips it.
if "%NO_PAUSE%"=="" (
  echo %cmdcmdline% | find /i "%~nx0" >nul
  if not errorlevel 1 pause
)
exit /b %CODE%