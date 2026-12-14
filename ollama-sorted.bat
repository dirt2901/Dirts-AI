@echo off
rem ===========================================================================
rem  ollama-sorted.bat
rem
rem  Windows launcher for ollama-sorted.py. It finds a Python 3 interpreter
rem  and runs the script from this folder. Flags you pass after the file name
rem  are forwarded.
rem
rem  The script copies catalogs/ollama-dont-have.csv to
rem  catalogs/ollama-sorted.csv sorted by size, smallest first, with a
rem  running_total_gb column tallying the size so far.
rem
rem  Examples:
rem    ollama-sorted.bat
rem    ollama-sorted.bat --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0ollama-sorted.py" (
  echo Missing script: %~dp0ollama-sorted.py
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

%PY% "%~dp0ollama-sorted.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
