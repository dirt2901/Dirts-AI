@echo off
setlocal EnableExtensions
title Install Windows Sandbox
chcp 437 >nul

echo ============================================================
echo  WINDOWS SANDBOX INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300)
echo ============================================================
echo.
echo Windows Sandbox is a disposable Windows environment. It uses the Microsoft
echo hypervisor, so this script also enables the Hyper-V platform pieces it needs.
echo.
echo It will NOT reboot your machine.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"') do set "OSNAME=%%A"
echo Detected: %OSNAME%
echo %OSNAME% | findstr /i "Pro Enterprise Education" >nul
if errorlevel 1 (
    echo.
    echo [!] Windows Sandbox needs Pro, Enterprise or Education. Home is not supported.
    pause
    exit /b 1
)

echo.
echo Current state of the sandbox feature:
dism /online /get-featureinfo /featurename:Containers-DisposableClientVM | findstr /i "State"

echo.
choice /c YN /m "Enable Windows Sandbox now"
if errorlevel 2 goto :cancel

echo.
echo Enabling Windows Sandbox + Hyper-V platform...
dism /online /enable-feature /featurename:Containers-DisposableClientVM /all /norestart
if errorlevel 3010 goto :reboot
if errorlevel 1 goto :failed

dism /online /enable-feature /featurename:Microsoft-Hyper-V-All /all /norestart
if errorlevel 3010 goto :reboot

echo.
echo Done. Reboot to finish.
goto :end

:reboot
echo.
echo Changes applied. A REBOOT IS REQUIRED before the sandbox can start.
goto :end

:end
echo.
echo After rebooting, launch it from the Start menu: "Windows Sandbox".
echo Verify feature state with:
echo    Get-WindowsOptionalFeature -Online -FeatureName Containers-DisposableClientVM
echo.
pause
exit /b 0

:failed
echo.
echo [!] DISM failed. Check that virtualization is enabled in firmware and that no
echo     Group Policy blocks optional features on this machine.
pause
exit /b 1

:cancel
echo Cancelled. No changes made.
pause
exit /b 0
