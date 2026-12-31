@echo off
rem ===========================================================================
rem  install.bat - Windows batch launcher for install.ps1
rem
rem  Double-click or run from a terminal. Flags are forwarded to install.ps1:
rem    install.bat
rem    install.bat -InstallDir "C:\Tools\Finder"
rem    install.bat -PythonPath "C:\Python312\python.exe"
rem    install.bat -FossilPath "C:\Tools\Fossil\fossil.exe"
rem ===========================================================================
setlocal

if not exist "%~dp0install.ps1" (
  echo Missing script: %~dp0install.ps1
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
exit /b %ERRORLEVEL%
