@echo off
rem ===========================================================================
rem  install.cmd - Windows launcher for install.ps1
rem
rem  Double-click or run from a terminal. Flags are forwarded to install.ps1:
rem    install.cmd
rem    install.cmd -InstallDir "C:\Tools\Finder"
rem    install.cmd -FossilPath "C:\Tools\Fossil\fossil.exe"
rem ===========================================================================
setlocal

if not exist "%~dp0install.ps1" (
  echo Missing script: %~dp0install.ps1
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
exit /b %ERRORLEVEL%
