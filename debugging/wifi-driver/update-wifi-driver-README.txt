update-wifi-driver - install MediaTek RZ616 Wi-Fi driver 3.6.0.1434 from Z:\software
=================================================================================

WHAT IT DOES
  Downloads the new Wi-Fi driver package from the share into the machine's real
  Downloads folder, checks it, extracts it, installs it for the RZ616 Wi-Fi 6E
  adapter, and verifies the driver version:

    Source   : Z:\software\MediaTek_WLAN_v3.6.0.1434.cab
               (fallback \\dirty1\share\software\MediaTek_WLAN_v3.6.0.1434.cab)
    Saved to : C:\Users\<you>\Downloads\MediaTek_WLAN_v3.6.0.1434.cab (kept)
    SHA-256  : bb5be3f3230bab79e2dbd06d98964f5111af8525af0cd9d698489718f26e0d5f
    Installs : MediaTek Net Driver 3.6.0.1434 (replaces 3.4.0.1063, 2024-06-29)

  While downloading it prints live progress every second (MB done / total,
  percent, current and average MB/s) to the screen and the report; pauses,
  stalls, timeouts, hash mismatches, signature problems and pnputil errors are
  recorded immediately and listed in an ERRORS RECORDED section.

FILES (all in Z:\niah)
  Update-WiFi-Driver.bat       Double-click launcher (asks for administrator UAC)
  update-wifi-driver.ps1       The script
  update-wifi-driver-README.txt  This file

HOW TO RUN (on the RYZEN5600GT machine)
  1. Open Z:\niah (or the folder you copied these files into).
  2. Double-click Update-WiFi-Driver.bat and accept the UAC prompt (driver
     installation needs administrator rights).
  3. Wait a few seconds; the report update-wifi-report-<COMPUTERNAME>-<stamp>.txt
     is written next to the script. Copy that report back to Z:\niah.
  4. Check the result:
     - [OK] RZ616 driver is now 3.6.0.1434 = updated and active.
     - [OK] Driver 3.6.0.1434 installed ... reboot is required = pnputil exit
       code 3010 (success, reboot needed). Reboot Windows, then check Device
       Manager -> Network adapters -> RZ616 Wi-Fi 6E -> Driver, or run the
       script again (it will say already 3.6.0.1434).
     - [INFO]/[WARN] installed but active version shows the old one = reboot
       Windows, then check Device Manager -> Network adapters -> RZ616 Wi-Fi 6E
       -> Driver (or run the script again).
     - [OK] RZ616 driver is already 3.6.0.1434 = nothing to do.
     - [ERROR] lines + ERRORS RECORDED explain what failed.
  5. If Windows offered the same driver via Windows Update instead, that is fine
     too; this script is the offline/share path to the same version.

WHAT IT CHECKS
  - Finds the RZ616 device (PCI VEN_14C3 DEV_0616 / DEV_7922) and prints its
    current driver version, instance ID and hardware IDs before and after.
  - Verifies the cab SHA-256 and the driver's digital signatures before install.
  - Checks the device's hardware ID against the hardware IDs listed in the new
    INF before installing. The 3.6.0.1434 package only lists specific subsystem
    IDs (061614C3, E61614C3, E0CB105B, E0DB105B, 223C14C3, E0F8105B, 792214C3).
    If this machine's RZ616 has a different subsystem ID the script stops with a
    clear [ERROR] and does NOT install; the report shows the device's hardware
    IDs and the supported list so a vendor-specific driver can be found.
  - Uses "pnputil /add-driver <mtkwl6ex.inf> /install".
  - If no RZ616 device is present (for example this is a different machine), it
    still downloads, verifies and extracts the package but does NOT install it.
  - Read-only for the source share; writes the cab to Downloads, extracts to
    %TEMP%\mediatek-wifi-3.6.0.1434 (removed afterwards), and writes the report.

OPTIONS (for running the .ps1 directly from an elevated PowerShell)
  -DriverCab "<path>"         Different source cab.
  -ExpectedSha256 "<hex>"     Expected hash (empty string disables the check).
  -TargetVersion "3.6.0.1434" Expected driver version.
  -DownloadDir "<path>"       Different download folder/file.
  -OutputDirectory "<path>"   Folder for the report.

THE OLD DRIVER WAS REMOVED
  Z:\software\MediaTek_WLAN(v3.4.0.1063).zip and the old extracted
  MediaTek_WLAN(v3.4.0.1063) folder were deleted; the new package is
  Z:\software\MediaTek_WLAN_v3.6.0.1434.cab.
