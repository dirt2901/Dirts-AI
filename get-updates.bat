@echo off
rem ===========================================================================
rem  get-updates.bat  <size in GB>
rem
rem  Windows launcher for get-updates.py. It finds a Python 3
rem  interpreter and runs the script from this folder. Flags you pass after the
rem  file name are forwarded.
rem
rem  The script runs today's model scripts in order: update the missing-models
rem  spreadsheet, rank it by size, pick what fits your budget, then pull and
rem  pre-load them.
rem
rem  Example:
rem    get-updates.bat 100 --dry-run
rem    get-updates.bat 50 --yes
rem ===========================================================================
setlocal

if not exist "%~dp0get-updates.py" (
  echo Missing script: %~dp0get-updates.py
  set "CODE=1"
  goto :finish
)

rem Find Python 3, and offer to install it when it is missing.
set "PY="
set "PROBE=import sys; raise SystemExit(0 if sys.version_info.major == 3 else 1)"
py -3 -c "%PROBE%" >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python -c "%PROBE%" >nul 2>&1
  if not errorlevel 1 set "PY=python"
)
if not defined PY (
  echo Python 3 is required but was not found on PATH.
  winget --version >nul 2>&1
  if errorlevel 1 (
    echo Install it from https://python.org and try again.
    set "CODE=1"
    goto :finish
  )
  set /p "ANSWER=Install Python 3 now with winget? [y/N] "
  if /i not "%ANSWER%"=="y" (
    echo Not installed. Get it from https://python.org
    set "CODE=1"
    goto :finish
  )
  winget install -e --id Python.Python.3.13 --accept-source-agreements --accept-package-agreements
  rem A fresh install may not be on this window's PATH yet; probe again.
  py -3 -c "%PROBE%" >nul 2>&1
  if not errorlevel 1 set "PY=py -3"
  if not defined PY (
    python -c "%PROBE%" >nul 2>&1
    if not errorlevel 1 set "PY=python"
  )
  if not defined PY (
    echo Python was installed but is not usable in this window. Close it, open a new one and run this again.
    set "CODE=1"
    goto :finish
  )
)

%PY% "%~dp0get-updates.py" %*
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
