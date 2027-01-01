@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title installer-test - Finder installer VM test

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for installer-test...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

if not exist "%~dp0installer-test.ps1" (
    echo ERROR: installer-test.ps1 was not found next to this batch file.
    pause
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer-test.ps1" %*
set "RC=%ERRORLEVEL%"
echo.
echo installer-test finished with exit code %RC%.
pause
exit /b %RC%
