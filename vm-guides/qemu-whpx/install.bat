@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Install QEMU + WHPX
chcp 437 >nul

echo ============================================================
echo  QEMU + WHPX INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300), Ryzen 9 7940HS
echo ============================================================
echo.
echo This script does three things:
echo   1. Enables Windows Hypervisor Platform (WHPX) - required for acceleration
echo   2. Installs QEMU via winget
echo   3. Creates a working folder and tells you what else to download
echo.
echo QEMU has no GUI. Everything is command lines. That is the point of it.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ------------------------------------------------------------
echo STEP 1: Windows Hypervisor Platform
echo ------------------------------------------------------------
dism /online /get-featureinfo /featurename:HypervisorPlatform | findstr /i "State"
choice /c YN /m "Enable WHPX (needed for -accel whpx)"
if errorlevel 2 goto :skipwhpx
dism /online /enable-feature /featurename:HypervisorPlatform /all /norestart
echo WHPX enabled. REBOOT before using it.
goto :qemu
:skipwhpx
echo Skipped. QEMU will fall back to TCG emulation, which is roughly 10-50x slower.

:qemu
echo.
echo ------------------------------------------------------------
echo STEP 2: QEMU
echo ------------------------------------------------------------
where qemu-system-x86_64 >nul 2>&1
if not errorlevel 1 (
    echo QEMU already on PATH:
    qemu-system-x86_64 --version | findstr /i version
    goto :extras
)

where winget >nul 2>&1
if errorlevel 1 goto :manual

winget install --id SoftwareFreedomConservancy.QEMU -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 goto :manual
echo QEMU installed. Open a NEW terminal so PATH updates.

:extras
echo.
echo ------------------------------------------------------------
echo STEP 3: the two downloads QEMU does not include
echo ------------------------------------------------------------
if not exist "C:\Users\%USERNAME%\qemu-work" mkdir "C:\Users\%USERNAME%\qemu-work"
echo Created working folder: C:\Users\%USERNAME%\qemu-work
echo.
echo You still need, for a Windows 11 guest:
echo   - Windows 11 x64 ISO                        (from microsoft.com)
echo   - virtio-win ISO   (drivers)                https://github.com/virtio-win/virtio-win-pkg-scripts
echo   - OVMF UEFI firmware (edk2)                 https://github.com/tianocore/edk2/releases
echo   - swtpm for the virtual TPM                 https://github.com/stefanberger/swtpm-win
echo.
choice /c YN /m "Open the virtio-win download page now"
if errorlevel 2 goto :manual
start "" "https://github.com/virtio-win/virtio-win-pkg-scripts/blob/master/README.md"

:manual
echo.
echo PATH note: if qemu-system-x86_64 is still not found, add
echo   C:\Program Files\qemu
echo to your PATH, then open a new terminal.
echo.
echo REBOOT if WHPX was enabled. Then read steps-to-install.txt.
pause
exit /b 0
