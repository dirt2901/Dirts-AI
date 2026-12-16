@echo off
rem ===========================================================================
rem  update-grades.bat
rem
rem  Windows launcher for update-grades.py. Finds Python 3 and runs the script
rem  from this folder; flags after the file name are forwarded.
rem
rem  The script recomputes the model ranking in grading.txt from every
rem  eval-grades.csv and appends an UPDATE LOG entry for each run it has not
rem  seen before. Running it again adds nothing.
rem
rem  Examples:
rem    update-grades.bat
rem    update-grades.bat --dry-run
rem    update-grades.bat --root C:\path\to\ai-results --out C:\path\grading.txt
rem ===========================================================================
setlocal

if not exist "%~dp0update-grades.py" (
  echo Missing script: %~dp0update-grades.py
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

%PY% "%~dp0update-grades.py" %*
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
