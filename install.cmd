@echo off
rem ===========================================================================
rem  install.cmd - Windows launcher for install.ps1
rem
rem  Pulls NIAH from the GitHub branch "niah", checks dependencies, asks
rem  permission before installing anything, and installs NIAH for this user.
rem
rem  Examples:
rem    install.cmd
rem    install.cmd -Dir C:\Tools\niah
rem    install.cmd -NoPath
rem ===========================================================================
setlocal

if not exist "%~dp0install.ps1" (
  echo Missing script: %~dp0install.ps1
  exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
set "CODE=%ERRORLEVEL%"

echo.
if not "%CODE%"=="0" (
  echo Installer exit code: %CODE%
) else (
  echo Installer finished.
)
exit /b %CODE%
