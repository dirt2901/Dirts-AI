@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title cleanup step 6

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges to close VMs and clean up step 6...
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0cleanup-step6.ps1"
set "RC=%ERRORLEVEL%"
echo.
if "%RC%"=="0" (echo Cleanup complete.) else (echo Cleanup finished with errors, exit code %RC%.)
pause
exit /b %RC%
