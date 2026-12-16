@echo off
rem ===========================================================================
rem  update-test.bat
rem
rem  Windows launcher for update-test.py. Finds Python 3 and runs the script
rem  from this folder; flags after the file name are forwarded.
rem
rem  The script scans every graded run folder under ai-results and rewrites
rem  C:\Users\dirt\tests\catalogs\tested-matrix.csv: one row per model, one column per
rem  prompt.
rem
rem  Cell values: a number = average score on that prompt; "tested" = ran but
rem  no scored answer (ungradable or not graded); blank = never tested.
rem
rem  Examples:
rem    update-test.bat
rem    update-test.bat --dry-run
rem    update-test.bat --out C:\some\where\matrix.csv
rem ===========================================================================
setlocal

if not exist "%~dp0update-test.py" (
  echo Missing script: %~dp0update-test.py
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

%PY% "%~dp0update-test.py" %*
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
