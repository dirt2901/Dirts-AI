---
type: advice
job: advisor
observed_at: 2026-12-24T17:02:54-06:00
updated: 2026-12-24
as_of: 2026-12-24
claim_status: draft
outcome: partial
matter: Morefine mini PC Windows 11 crash
sources:
  - conversation: >-
      Owner (2026-12-24): "on my Morefine minipc with a Ryzen AI 365 and 96G ram I am getting
      windows 11 crashes with a Watchdog Violation error x144 and the screen hangs after 100%
      collection of info. What is causing this?"
  - session-host probe 2026-12-24: Win32_ComputerSystem on this session's machine reports
    Manufacturer GEEKOM, Model A7 Max, TotalPhysicalMemory 98554515456 bytes (not the Morefine)
tags: [advice, windows11, crash, bugcheck, watchdog, minipc, amd, ryzen-ai]
---
# Advice: Morefine mini PC Windows 11 WATCHDOG_VIOLATION / 0x144 crashes

## Bottom line

The label and the code you gave point at two different Windows bug checks: **WATCHDOG_VIOLATION
(DPC_WATCHDOG_VIOLATION) is 0x133**, while **0x144 is BUGCODE_NDIS_DRIVER**. Confirm which one the
machine actually records before changing drivers, because 0x144 points at a network driver (Wi-Fi,
Ethernet, VPN, or a virtual switch), and 0x133 points at any driver holding the CPU too long at high
IRQL (on this class of mini PC: AMD iGPU, Wi-Fi, chipset, or NVMe firmware). The hang after "100%
collecting info" is the crash-dump/reboot phase, not the cause; it usually means the dump write is
stuck or no dump was written, so grab the recorded bug check from Event Viewer and switch to a small
memory dump. No dump or diagnostic data from the Morefine was available to me this session, so
everything below is a triage plan, not a confirmed diagnosis.

## Request and owner statements

- Owner question (verbatim, 2026-12-24): "on my Morefine minipc with a Ryzen AI 365 and 96G ram I
  am getting windows 11 crashes with a Watchdog Violation error x144 and the screen hangs after 100%
  collection of info. What is causing this?"
- Owner-stated facts: Morefine mini PC; Ryzen AI 365; 96 GB RAM; Windows 11; recurring crashes;
  screen text described as "Watchdog Violation" plus "x144"; the screen hangs after reaching 100% of
  info collection.
- Not stated / not available: the Morefine model, BIOS/EC version, whether 96 GB was factory-installed
  or added, exact stop code and stop parameters as recorded, the "What failed" driver (if shown),
  crash timings or triggers, installed network/VPN/virtualization software, whether a dump file
  exists, and whether the machine is reachable from this session.
- This session's host probe (2026-12-24, Win32_ComputerSystem): current machine is Manufacturer
  GEEKOM, Model A7 Max, 98,554,515,456 bytes RAM. The affected Morefine was not accessible, so no
  event logs, dumps, or driver inventory from it were inspected.

## Scope check

Technical troubleshooting advice for the owner's own hardware, not a legal, medical, tax, or financial
question. Draft for the owner's judgment. Driver/bugcheck details below are general field knowledge
plus what was probed on this host; they were not verified against vendor pages this session because
the recorded web grant is scoped to the computerdesign.locals.com archive.

## Issues spotted

1. Which stop code is real - DPC_WATCHDOG_VIOLATION (0x133) or BUGCODE_NDIS_DRIVER (0x144)? The fix
   branches differ.
2. Why the dump phase hangs at 100%, and whether a minidump/MEMORY.DMP was actually written.
3. Whether the trigger is GPU/AI load, Wi-Fi/network activity, sleep/wake, idle, or random; that
   narrows the driver.
4. Whether 96 GB (2x48 GB DDR5) is stable in this mini PC's BIOS/memory controller - a plausible
   secondary cause or aggravator, not the first suspect for a single repeated driver-style code.
5. Driver and BIOS currency: Morefine BIOS/EC, AMD chipset, AMD Radeon iGPU, Wi-Fi/Ethernet, NVMe
   firmware, and any third-party filters (VPN, anti-malware, virtual switch).

## Findings

- **[Verified - this session, this host]** The current session runs on a GEEKOM A7 Max, not the
  Morefine: Win32_ComputerSystem returned Manufacturer `GEEKOM`, Model `A7 Max`,
  TotalPhysicalMemory `98554515456` bytes. No first-hand crash data from the Morefine exists here.
- **[Verified - this session, workspace]** No prior note, journal entry, or profile line mentions a
  Morefine, a Ryzen AI 365, or this crash; `brain/me.md`, `brain/notes/`, `journal/`, and
  `brain/state/today.md` have no record of the machine.
- **[Reported - general Windows bugcheck knowledge, not re-verified against Microsoft docs this
  session]** WATCHDOG_VIOLATION / DPC_WATCHDOG_VIOLATION is bug check 0x00000133; 0x00000144 is
  BUGCODE_NDIS_DRIVER. They are different bug checks, so one of the two identifiers is likely
  misread or from a different UI (BSOD line vs. Reliability Monitor/Event Viewer).
- **[Reported - general Windows behavior]** 0x133 means a driver or firmware ran too long at
  DISPATCH_LEVEL or a DPC stalled the watchdog. Common sources on Ryzen AI 300 mini PCs: AMD Radeon
  iGPU driver (`amdkmdag.sys`, including Vulkan/compute or display hotplug/resume paths), Wi-Fi and
  Bluetooth drivers, AMD chipset/PMF/GPIO/PSP drivers, NVMe storage driver/firmware, audio/USB4, and
  third-party filter drivers (anti-malware, fan/RGB utilities, VPN, virtualization).
- **[Reported - general Windows behavior]** 0x144 means an NDIS network driver called a bug check
  itself: Wi-Fi miniport driver, Ethernet driver, a VPN/NDIS lightweight filter, or a virtual switch
  (Hyper-V/WSL/Docker, VirtualBox/VMware bridged networking). `!analyze -v` on the dump names the
  module.
- **[Reported - general Windows behavior]** The "100% collecting info" hang is the crash-dump and
  reboot stage. With 96 GB RAM a kernel/automatic dump still usually completes in seconds to a
  couple of minutes (it writes only kernel memory); a hang that never finishes suggests the storage
  stack (NVMe driver/firmware) is also stuck, the dump target/pagefile/free space is wrong, or the
  display does not come back. Forcing power off repeatedly risks file-system corruption and can
  leave no minidump for analysis.
- **[Reported - general hardware behavior]** 96 GB on a mini PC is typically 2x48 GB DDR5 SO-DIMM.
  At DDR5-5600 this is near the memory controller's comfort limit on some units; memory-training or
  signal-integrity instability usually produces varied bugchecks (0x1A, 0x50, 0x3B, 0x7E, 0xD1)
  rather than one repeatable code, so test memory after driver/BIOS steps if the single code
  persists.

## View and what would change it

1. **Confirm the code first.** After the next boot run (or open Event Viewer -> Windows Logs ->
   System):
   ```powershell
   Get-WinEvent -FilterHashtable @{LogName='System'; Id=1001} -MaxEvents 10 | Format-List TimeCreated, Message
   ```
   Event 1001 (BugCheck) records the bugcheck code, its parameters, and whether a dump was saved.
   If 1001 is missing, check Event 41 (Kernel-Power) and `C:\Windows\Minidump\*.dmp` /
   `C:\Windows\MEMORY.DMP`.
2. **If it is 0x144 (NDIS):** list adapters/bindings and remove or update VPN/virtual-switch filters
   first; then update Wi-Fi and Ethernet drivers from Morefine or the chip vendor; test on Ethernet
   with Wi-Fi disabled, and vice versa. In Device Manager, turn off "Allow the computer to turn off
   this device to save power" on the network adapter as a test.
3. **If it is 0x133 (DPC watchdog):** update in this order - Morefine BIOS/EC (latest), AMD chipset
   driver package from AMD, AMD Radeon iGPU driver from AMD, then Wi-Fi/Bluetooth and Ethernet from
   the chip vendor or Morefine. If crashes started after a Windows Update driver, roll that driver
   back. If they happen only during Ollama/AI/Vulkan work on the iGPU, the iGPU driver is the prime
   suspect.
4. **Make the next crash give evidence.** Set System Properties -> Advanced -> Startup and Recovery
   -> Settings -> "Small memory dump (256 KB)", keep "Write an event to the system log" checked,
   confirm a system-managed pagefile on C:, and at least ~10-20 GB free on C:. Then run WinDbg on the
   minidump (`!analyze -v`) and read `MODULE_NAME`/`IMAGE_NAME`.
5. **Test the hardware angle after drivers/BIOS.** Reseat the two SO-DIMMs; if the 96 GB kit was
   added by the owner, run MemTest86 (or `mdsched`) and try BIOS default/EXPO-off or a lower memory
   speed if the BIOS allows it; test one module at a time if the kit is suspected. If a specific
   module fails or the system is stable only at lower speed, that is the finding.
6. **For the 100% hang specifically:** if it persists with a 256 KB small dump configured, check
   NVMe model/firmware (vendor tool, health/temperature) and whether the BIOS has storage power or
   ASPM settings; note whether the machine eventually reboots if left 5-10 minutes.

What would change this view: a dump naming `amdkmdag.sys` / a Wi-Fi driver / `ndis.sys` / an NVMe
driver; crashes starting exactly after a Windows or driver update; stability after a clean driver or
network-filter removal; memory errors in MemTest86 or stability after lowering memory speed.

Cost of being wrong: guessing a single driver and reinstalling everything at once loses the
ability to attribute the fix and may destabilize a working install. Confirm the stop code and the
dump's named module first.

## Refer out

Not a licensed-professional matter. For hardware repair or warranty, use Morefine support with the
Event Viewer 1001 details and dump; for a confirmed bad SO-DIMM, the module seller/Morefine.

## Next step

Owner: collect the Event 1001 details (bugcheck code, parameters, dump-saved line), whether
`C:\Windows\Minidump` contains a `.dmp`, the Morefine model/BIOS version, and answers to: when it
crashes (idle, AI/GPU load, Wi-Fi activity, sleep/wake, external monitor), and what changed recently
(Windows update, VPN, antivirus, Hyper-V/WSL/Docker, RAM install). Bring those back and I will
narrow the driver branch.

## Outcome and persistence

`outcome: partial` - general causes and a triage sequence are given, but no crash dump, Event 1001
record, or device/driver data from the Morefine was available, so the specific culprit is unknown
until that evidence is supplied. Authoritative note: this file (`claim_status: draft`). Companion
recall receipt: `brain/notes/advice/2026-12-24-morefine-watchdog-0x144-recall.md`.
