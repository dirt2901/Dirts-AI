@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title step-5 build guest bootstrap payload
set "BUILDER=%~dp0step-5-build.ps1"

if not exist "%BUILDER%" (
    echo ERROR: Missing builder script: %BUILDER%
    pause
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%BUILDER%" %*
set "RC=%ERRORLEVEL%"
echo.
if not "%RC%"=="0" (
    echo Step 5 failed with exit code %RC%.
) else (
    echo Step 5 files are ready under %~dp0http-server.
    echo Start step-3.bat if it is not already running, then use the commands from step-4.
)
pause
exit /b %RC%
