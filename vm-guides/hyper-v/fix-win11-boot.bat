@echo off
setlocal
title Fix Win11 VM boot order

net session >nul 2>&1
if errorlevel 1 (
    echo Requesting administrator rights...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ============================================================
echo  Fix Win11 VM boot: checkpoint + DVD-first boot order
echo ============================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0fix-win11-boot.ps1"

echo.
echo ------------------------------------------------------------
echo Script finished. Read the messages above.
echo If it says VMConnect opened, switch to that window:
echo   click inside it, HOLD SPACEBAR, click the green Start button.
echo ------------------------------------------------------------
pause
