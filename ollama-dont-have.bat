@echo off
rem ===========================================================================
rem  ollama-dont-have.bat
rem
rem  Windows launcher for ollama-dont-have.py. It finds a Python 3 interpreter
rem  and runs the script from this folder. Flags you pass after the file name
rem  are forwarded.
rem
rem  The script copies catalogs/ollama-clean-models.csv to
rem  catalogs/ollama-dont-have.csv, removing every model Ollama already has
rem  (installed or currently loaded).
rem
rem  Examples:
rem    ollama-dont-have.bat
rem    ollama-dont-have.bat --dry-run
rem ===========================================================================
setlocal

if not exist "%~dp0ollama-dont-have.py" (
  echo Missing script: %~dp0ollama-dont-have.py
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

%PY% "%~dp0ollama-dont-have.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
