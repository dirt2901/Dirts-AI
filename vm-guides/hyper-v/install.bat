@echo off
setlocal EnableExtensions
title Install Hyper-V
chcp 437 >nul

echo ============================================================
echo  HYPER-V INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300), Ryzen 9 7940HS
echo ============================================================
echo.
echo This script will:
echo   1. Check that this is Windows 11 Pro/Enterprise/Education
echo   2. Enable Microsoft-Hyper-V-All
echo   3. Enable HypervisorPlatform and VirtualMachinePlatform
echo   4. Report status and ask you to reboot yourself
echo.
echo It will NOT reboot your machine. It will NOT create a virtual switch.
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
    echo [!] This edition cannot install Hyper-V. Home edition is blocked by design.
    echo     Stop here. Use vmware-workstation-pro or virtualbox instead.
    pause
    exit /b 1
)

echo.
echo Current feature state:
dism /online /get-featureinfo /featurename:Microsoft-Hyper-V-All | findstr /i "State"
echo.
choice /c YN /m "Enable Hyper-V and reboot later"
if errorlevel 2 goto :cancel

echo.
echo Enabling Microsoft-Hyper-V-All (this takes a minute)...
dism /online /enable-feature /featurename:Microsoft-Hyper-V-All /all /norestart
if errorlevel 3010 goto :rebootneeded
if errorlevel 1 goto :failed

echo Enabling HypervisorPlatform (needed by QEMU/WHPX and some tools)...
dism /online /enable-feature /featurename:HypervisorPlatform /all /norestart
if errorlevel 3010 goto :rebootneeded

echo Enabling VirtualMachinePlatform (needed by WSL2 and Docker)...
dism /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
if errorlevel 3010 goto :rebootneeded

echo.
echo Done. A reboot is required before Hyper-V Manager will work.
goto :end

:rebootneeded
echo.
echo Changes applied. A REBOOT IS REQUIRED. Reboot when convenient and re-run this
echo script to confirm state, or check with:  Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All

:end
echo.
echo After rebooting, verify with:
echo    Get-CimInstance Win32_ComputerSystem ^| Select HypervisorPresent
echo    Get-VM
echo.
pause
exit /b 0

:failed
echo.
echo [!] DISM failed. Run "dism /online /get-featureinfo /featurename:Microsoft-Hyper-V-All"
echo     and copy the output when asking for help.
pause
exit /b 1

:cancel
echo Cancelled. No changes made.
pause
exit /b 0
