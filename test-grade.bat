@echo off
rem ===========================================================================
rem  test-grade.bat
rem
rem  Windows launcher for test-grade.py. Runs the full local cycle:
rem    1 update-test   2 make-tests   3 run-new-tests
rem    4 grade new runs (evaluate-results.py + OpenCode grader)
rem    5 update-grades (stores grading.txt in Z:\ai-test-scripts)
rem    6 remove-omits
rem
rem  Examples:
rem    test-grade.bat
rem    test-grade.bat --dry-run
rem    test-grade.bat --yes
rem    test-grade.bat --skip-tests
rem ===========================================================================
setlocal

if not exist "%~dp0test-grade.py" (
  echo Missing script: %~dp0test-grade.py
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

%PY% "%~dp0test-grade.py" %*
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
