@echo off
rem ===========================================================================
rem  get-ollama-models.bat
rem
rem  Windows launcher for get-ollama-models.py. It finds a Python 3 interpreter
rem  and runs the script from this folder. Flags you pass after the file name
rem  are forwarded.
rem
rem  The script lists every Ollama library model with its size and parameter
rem  size and tests each distinct model for MLX support and chat capability.
rem  It is meant to be run about once a month; a full run records the date in
rem  last-ollama-pull.txt.
rem
rem  Examples:
rem    get-ollama-models.bat
rem    get-ollama-models.bat --limit 5
rem    get-ollama-models.bat --workers 4
rem ===========================================================================
setlocal

if not exist "%~dp0get-ollama-models.py" (
  echo Missing script: %~dp0get-ollama-models.py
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

%PY% "%~dp0get-ollama-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
