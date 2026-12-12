@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Install Oracle VirtualBox
chcp 437 >nul

echo ============================================================
echo  ORACLE VIRTUALBOX INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300), Ryzen 9 7940HS
echo ============================================================
echo.
echo IMPORTANT - read this before continuing:
echo   This machine has VBS / Memory Integrity RUNNING, which means the Microsoft
echo   hypervisor already owns AMD-V. VirtualBox cannot get native AMD-V here.
echo   It needs the Windows Hypervisor Platform (WHPX) feature to run at all, and it
echo   will then be slower than native. This script offers to enable WHPX.
echo.
echo It will NOT disable Memory Integrity or Hyper-V for you. That is your call.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Hypervisor state right now:
powershell -NoProfile -Command "$cs=Get-CimInstance Win32_ComputerSystem; '  HypervisorPresent = ' + $cs.HypervisorPresent"
dism /online /get-featureinfo /featurename:HypervisorPlatform | findstr /i "State"
echo.

echo ------------------------------------------------------------
echo STEP 1 of 2: Windows Hypervisor Platform (WHPX)
echo ------------------------------------------------------------
choice /c YN /m "Enable WHPX so VirtualBox can start VMs"
if errorlevel 2 goto :skipwhpx
dism /online /enable-feature /featurename:HypervisorPlatform /all /norestart
echo WHPX enabled (a reboot is required before it takes effect).
goto :install
:skipwhpx
echo Skipped. VirtualBox will probably fail to start VMs with a VT-x/AMD-V error
echo until WHPX is enabled or Memory Integrity is turned off.

:install
echo.
echo ------------------------------------------------------------
echo STEP 2 of 2: VirtualBox itself
echo ------------------------------------------------------------
where winget >nul 2>&1
if errorlevel 1 goto :manual

winget install --id Oracle.VirtualBox -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 goto :manual

set "VBM=%ProgramFiles%\Oracle\VirtualBox\VBoxManage.exe"
if exist "%VBM%" (
    echo.
    echo Installed version:
    "%VBM%" --version
)
goto :done

:manual
echo.
echo winget did not complete. Install by hand:
echo   https://www.virtualbox.org/wiki/Downloads
echo   Choose "Windows hosts", run the .exe, accept the driver install prompts.
start "" "https://www.virtualbox.org/wiki/Downloads"
pause
exit /b 1

:done
echo.
echo Optional: the Extension Pack (USB 2.0/3.0, VRDP, disk encryption).
echo   Free for personal/educational/evaluation use. COMMERCIAL USE NEEDS AN ORACLE
echo   LICENCE - do not install it on a work machine without checking.
echo.
echo REBOOT NOW if WHPX was enabled, then read steps-to-install.txt.
echo.
echo NETWORKING NOTE: this script adds no adapters, but VirtualBox creates a
echo "VirtualBox Host-Only Network" adapter on the host. Disable it while unused:
echo    Get-NetAdapter ^| Where-Object Name -like "*Host-Only*" ^| Disable-NetAdapter -Confirm:$false
echo Guests get a network only if you attach one in the VM settings. A new VM with
echo "Not attached" has no networking. See host-network-audit.txt.
echo To confirm the guest is really accelerated, look for the turtle icon in the VM
echo status bar: turtle = slow path, no turtle = native.
pause
exit /b 0
