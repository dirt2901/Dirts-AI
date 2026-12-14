@echo off
rem ===========================================================================
rem  ollama-clean-models.bat
rem
rem  Windows launcher for ollama-clean-models.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script copies catalogs/ollama-models.csv to
rem  catalogs/ollama-clean-models.csv, leaving out the MLX models and the
rem  models that cannot chat.
rem  Anything listed in ollama-400-errors.txt or omit-models.txt is left out
rem  as well.
rem
rem  Examples:
rem    ollama-clean-models.bat
rem    ollama-clean-models.bat --dry-run
rem    ollama-clean-models.bat --keep-unknown
rem ===========================================================================
setlocal

if not exist "%~dp0ollama-clean-models.py" (
  echo Missing script: %~dp0ollama-clean-models.py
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

%PY% "%~dp0ollama-clean-models.py" %*
set "CODE=%ERRORLEVEL%"

:finish
echo.
if not "%CODE%"=="0" (
  echo Exit code: %CODE%
) else (
  echo Finished.
)
exit /b %CODE%
