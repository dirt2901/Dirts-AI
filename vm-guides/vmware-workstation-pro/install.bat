@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Install VMware Workstation Pro
chcp 437 >nul

echo ============================================================
echo  VMWARE WORKSTATION PRO INSTALLER
echo  Machine: Windows 11 Pro 26H2 (build 26300), Ryzen 9 7940HS
echo ============================================================
echo.
echo VMware Workstation Pro is FREE for personal, educational and commercial use.
echo There is no licence key. It is NOT on the Microsoft Store and the download is
echo behind a Broadcom account, so this script tries winget first, then opens the
echo vendor page if the package is not available.
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo Administrator rights are required. Re-launching elevated...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Checking for an existing install...
if exist "%ProgramFiles(x86)%\VMware\VMware Workstation\vmware.exe" (
    echo Already installed at "%ProgramFiles(x86)%\VMware\VMware Workstation"
    goto :verify
)
if exist "%ProgramFiles%\VMware\VMware Workstation\vmware.exe" (
    echo Already installed at "%ProgramFiles%\VMware\VMware Workstation"
    goto :verify
)

echo.
where winget >nul 2>&1
if errorlevel 1 (
    echo winget not found. Opening the Broadcom download page instead.
    goto :manual
)

echo Trying winget (the package ID has changed over time, so several are tried)...
for %%I in (Broadcom.VMware.WorkstationPro VMware.WorkstationPro VMware.WorkstationPlayer) do (
    echo   attempting %%I
    winget install --id %%I -e --accept-package-agreements --accept-source-agreements --silent
    if not errorlevel 1 goto :verify
)

echo.
echo winget did not have a matching package.
goto :manual

:manual
echo.
echo ============================================================
echo  MANUAL DOWNLOAD REQUIRED
echo ============================================================
echo  1. A free Broadcom Support Portal account is required.
echo  2. Complete the profile AND the export-compliance webform accurately -
echo     "dummy data" fails screening and delays approval, sometimes by weeks.
echo  3. Download "VMware Workstation Pro for Windows".
echo  4. Run the .exe installer and choose the FREE / no-licence-key path.
echo.
echo Opening the portal now.
start "" "https://support.broadcom.com/group/ecx/downloads"
echo.
echo When the installer finishes, re-run this script to verify.
pause
exit /b 0

:verify
echo.
echo vmware.exe present. Checking version...
powershell -NoProfile -Command "Get-Item 'C:\Program Files (x86)\VMware\VMware Workstation\vmware.exe','C:\Program Files\VMware\VMware Workstation\vmware.exe' -ErrorAction SilentlyContinue | ForEach-Object { $_.VersionInfo.FileVersion }"
echo.
echo Next: read steps-to-install.txt. Remember VMware will run in ULM mode on this
echo machine because Hyper-V/VBS owns the CPU virtualization features.
echo.
echo NETWORKING NOTE: the VMware installer adds host adapters VMnet1 (host-only)
echo and VMnet8 (NAT). This script did not. They are harmless by default, but on a
echo machine running Tailscale they can confuse routing. To disable them while you
echo are not using VMware:
echo    Get-NetAdapter ^| Where-Object Name -like "VMnet*" ^| Disable-NetAdapter -Confirm:$false
echo Re-enable with Enable-NetAdapter. See host-network-audit.txt.
pause
exit /b 0
