@echo off
rem ===========================================================================
rem  install.bat - simple Windows launcher for the NIAH installer
rem
rem  Double-click this file (or run it from a Command Prompt). It starts
rem  install.ps1 from the same folder, which pulls NIAH from GitHub, checks
rem  dependencies, and asks permission before installing anything.
rem
rem  Optional flags are passed through to install.ps1, for example:
rem    install.bat -NoPath
rem
rem  Set NIAH_NO_PAUSE=1 in the environment to skip the final "Press any key".
rem ===========================================================================
setlocal

if not exist "%~dp0install.ps1" (
  echo Missing script: %~dp0install.ps1
  echo Keep install.bat and install.ps1 together in the same folder.
  if not defined NIAH_NO_PAUSE pause
  exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
set "CODE=%ERRORLEVEL%"

echo.
if not "%CODE%"=="0" (
  echo Installer failed with exit code %CODE%.
) else (
  echo Installer finished successfully.
)

if not defined NIAH_NO_PAUSE pause
exit /b %CODE%
