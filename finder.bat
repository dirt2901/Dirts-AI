@echo off
rem ===========================================================================
rem  finder.bat - Windows batch launcher for finder.ps1
rem
rem  Checks prerequisites, runs the installer when approved, tests finder.py,
rem  and forwards all arguments to Finder.
rem ===========================================================================
setlocal

if not exist "%~dp0finder.ps1" (
  echo Missing script: %~dp0finder.ps1
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0finder.ps1" %*
exit /b %ERRORLEVEL%
