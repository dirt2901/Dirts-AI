@echo off
rem ===========================================================================
rem  ollama-by-size.bat
rem
rem  Windows launcher for ollama-by-size.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded, so "ollama-by-size.bat --in x.csv" works.
rem
rem  The script copies the model spreadsheet into a new one sorted by download
rem  size (smallest first) with a running-total column.
rem ===========================================================================
setlocal

if not exist "%~dp0ollama-by-size.py" (
  echo Missing script: %~dp0ollama-by-size.py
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

%PY% "%~dp0ollama-by-size.py" %*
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
