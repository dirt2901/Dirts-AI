@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title finder-test - Finder install and run VM test

net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting Administrator privileges for finder-test...
    if "%~1"=="" (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    ) else (
        powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs -ArgumentList '%*'"
    )
    exit /b
)

if not exist "%~dp0finder-test.ps1" (
    echo ERROR: finder-test.ps1 was not found next to this batch file.
    pause
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0finder-test.ps1" %*
set "RC=%ERRORLEVEL%"
echo.
echo finder-test finished with exit code %RC%.
pause
exit /b %RC%
