STEP 2 - HOW TO CHECK / IMPROVE THE NVME STORAGE PATH (Morefine M900)
======================================================================

Background: WinDbg showed two crashes directly in stornvme!ControllerReset, and the System log has
120 "stornvme 129 - Reset to device, \Device\RaidPort0" events. The boot drive is the NX-2TB 2280
NVMe (C:, firmware GTd74529). Do these steps first; Step 3 is the isolation test.

WHAT THE SCRIPT DOES
--------------------
1. On the Morefine, double-click: Do-Step-2-Storage-Checks.bat
   (accept the UAC prompt).
2. It writes Step-2-storage-report-YYYYMMDD-HHMMSS.txt in this folder with:
   - model, firmware, firmware-update-support, temperature/health of both NVMe drives
   - PCIe link speed/width of the NVMe controller
   - current power-plan PCIe ASPM setting (Off / Moderate / Maximum) and disk idle setting
   - total/recent stornvme 129 reset count, BugCheck 1001 events, minidump list
3. If PCIe ASPM is not Off, it asks Y/N to set "PCI Express Link State Power Management (ASPM)"
   to Off for the current power plan (AC and DC). Type Y to apply. This is a safe, reversible
   power setting; the report records how to revert it.
4. It cannot update BIOS/firmware or reseat the drive - do the manual steps below.

MANUAL STEPS - DO IN THIS ORDER
-------------------------------
A. RESEAT THE NVME DRIVE(S)
   1. Shut down, unplug power, wait 30 s, touch grounded metal (ESD).
   2. Open the case/service cover; locate the two M.2 slots (NX-2TB 2280 and Seagate FireCuda 520).
   3. Remove the NX-2TB screws, lift it out, wipe contacts with dry lint-free cloth, reinsert firmly
      at the slot angle, and screw down. Reseat the FireCuda the same way.
   4. Boot and check that Windows starts from C:.

B. CHECK / UPDATE BIOS (Morefine M900)
   1. Current BIOS from the report: GPT.4xx.NPB020.V107.P8C1M0C15.02.Morefine, dated 2026-09-14.
   2. Check Morefine's support/download page for the M900 for a BIOS newer than that date; if one
      exists, download and flash it exactly per their instructions (AC power connected).
   3. Enter BIOS (usually Del or F2 at power-on). Load setup defaults/Optimized Defaults.
   4. Find PCIe / power-saving options for the M.2/NVMe slots (names vary: PCIe ASPM, PCIe Power
      Management, NVMe power saving, ACPI/APST, L1 substates). Set them to Disabled / Off for the
      NVMe slot(s). Save & Exit.

C. CHECK NVME FIRMWARE (NX-2TB 2280)
   1. In the Step 2 report, look at "Firmware information" for the NX-2TB drive. Note its model,
      firmware (expected GTd74529) and whether firmware update is supported.
   2. Check the Morefine M900 support page and the NX-2TB seller/manufacturer page for a firmware
      update tool for the NX-2TB 2280 (or MediaTek/Innogrit/SMI controller utility, whichever the
      drive uses). Do NOT flash firmware from an unrelated drive model - confirm the exact model
      string first. If no firmware exists, skip to Step 3 (isolation test).
   3. Also check Windows Update > Advanced options > Optional updates > Driver updates for any
      NVMe/storage or chipset updates.

D. TEST SLOT VS DRIVE (quick isolation while still using the NX drive)
   1. If you are comfortable inside the case: power off/unplug, move the NX-2TB to the other M.2
      slot (remove the FireCuda temporarily if needed), boot Windows, and watch for Event 129/0x133.
   2. If resets continue with the NX-2TB in the other slot -> the drive itself is faulty.
      If resets stop in the other slot -> original slot/BIOS/ASPM problem.

E. AFTER ANY CHANGE, CHECK AGAIN
   - Re-run Do-Step-2-Storage-Checks.bat and compare stornvme 129 counts in the new report.
   - Or in PowerShell:
       Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='stornvme'; Id=129} -MaxEvents 20 | Format-Table TimeCreated, Id, Message -AutoSize
   - Also watch for new crash dumps (C:\Windows\Minidump) or BugCheck 1001 (0x133).
   - Give the machine a day or two of normal use (and Ollama/llama-server load if you want)
     before judging; reset clusters happened most days.

WHAT TO BRING BACK
------------------
- Step-2-storage-report-*.txt from this folder.
- If resets continue after these steps, do the isolation test in Z:\step-3.

WARNING: Disabling ASPM reduces a power-saving feature; it has no data risk and can be reverted
with the command printed in the report. Do not disable write-cache flushing or other device
policies.
