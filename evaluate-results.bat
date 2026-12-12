@echo off
rem ===========================================================================
rem  evaluate-results.bat
rem
rem  Windows launcher for evaluate-results.py. It finds a Python 3 interpreter
rem  and runs the script from this folder. Flags you pass after the file name
rem  are forwarded.
rem
rem  The script lists the Ollama runs that have not been graded yet, lets you
rem  pick one by number, and writes eval-input.md (the prompt plus every model's
rem  answer) for the grader. Runs already graded are never listed again, and a
rem  run without prompt.txt is reported instead of guessed at.
rem
rem  Examples:
rem    evaluate-results.bat
rem    evaluate-results.bat 2
rem    evaluate-results.bat --root C:\Users\dirt\tests\results
rem    evaluate-results.bat --mark-ungradable
rem    evaluate-results.bat --run "<run folder>" --check --report
rem ===========================================================================
setlocal

if not exist "%~dp0evaluate-results.py" (
  echo Missing script: %~dp0evaluate-results.py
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

%PY% "%~dp0evaluate-results.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
