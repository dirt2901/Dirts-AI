# Morefine crash diagnostic collector (read-only)

One-off helper for the Morefine mini PC (Ryzen AI 365, 96 GB RAM, Windows 11) that crashes with
DPC_WATCHDOG_VIOLATION (0x133). It gathers the evidence needed to identify the driver causing the
DPC watchdog crash.

## How to run on the Morefine

1. Copy this whole `morefine-crash-report` folder to the Morefine (Desktop or Downloads is fine).
2. Double-click `Collect-Morefine-Crash-Info.bat` and accept the UAC prompt. It opens an elevated
   window, collects for about a minute, prints the report path, and waits at "Press any key".
   If UAC is declined, it still runs without admin rights but cannot read/copy `C:\Windows\Minidump`
   or some disk health counters.
3. In the same folder you get:
   - `Morefine-crash-report-YYYYMMDD-HHMMSS.txt` - the report to bring back.
   - `Morefine-minidumps\` (if `C:\Windows\Minidump\*.dmp` existed) - up to 3 newest minidumps
     copied next to the report.
4. Copy the `.txt` file and, if present, the `Morefine-minidumps` folder back into this folder
   (or anywhere in the Chief workspace) and tell Chief they are there.

## What it collects

- At-a-glance summary: Windows build, BIOS, board, CPU, RAM modules and trained speed, GPU driver,
  crash-dump setting, recent BugCheck 1001 and Kernel-Power 41 events.
- System/BIOS/TPM-less basics, CPU, memory modules/slots/pagefile.
- GPU/display drivers and recent display TDR events.
- Disks, volumes, firmware revisions, storage controller drivers, reliability counters, disk errors.
- Network adapters, driver versions, enabled NDIS bindings/filters, Bluetooth drivers, Hyper-V switches.
- Other non-Microsoft signed drivers, problem devices, newest third-party drivers.
- CrashControl/dump settings, `C:\Windows\Minidump` listing, `MEMORY.DMP`, `LiveKernelReports`.
- BugCheck 1001, Kernel-Power 41, EventLog 6008, WHEA-Logger, recent System critical/errors,
  Application Error/Hang events.
- `powercfg /a`, `/getactivescheme`, `/lastwake`, fast-startup/hibernation registry values.
- Hotfixes, recent Windows Update events, installed programs (with notable matches highlighted),
  running processes.
- Copies the newest 3 minidumps (<= 100 MB each) to `Morefine-minidumps`.

## Safety

- Read-only: reads system/event/driver data; writes only the report `.txt` and optional minidump
  copies inside this folder. It does not change drivers, registry, services, power settings, or logs.
- No network access, no uploads, no credentials. The report contains local machine/event details
  (computer name, installed programs, driver list); review before sharing outside your own use.

## Files

- `Collect-Morefine-Crash-Info.bat` - launcher (tries to elevate; falls back to non-admin).
- `collect-morefine-crash-info.ps1` - the collector (Windows PowerShell 5.1 compatible).
- `Collect-Morefine-Evidence.bat` - launcher for the second-stage evidence collector (elevates).
- `collect-morefine-evidence.ps1` - second-stage collector for WinDbg evidence: creates a new
  `Morefine-evidence-YYYYMMDD-HHMMSS` folder next to the script containing all `Minidumps\*.dmp`,
  small `LiveKernelReports\**\*.dmp` (AMD_WATCHDOG/WATCHDOG, enlarged files >250 MB listed as
  skipped), full System/Application (+ storage/kernel/update) `.evtx` event logs, and
  `EVIDENCE-MANIFEST.txt` with sizes, SHA-256 hashes, skipped items and errors.

## Second-stage evidence run (for WinDbg analysis)

1. On the Morefine, double-click `Collect-Morefine-Evidence.bat` (accept UAC).
2. It creates `Morefine-evidence-YYYYMMDD-HHMMSS\` beside the script.
3. Copy that whole folder back to Chief (or report its path if it is already on the shared drive).
   It contains all five minidumps (including 12/13 and 12/18), the small AMD_WATCHDOG / WATCHDOG
   live dumps, full event logs, and the manifest list of anything skipped or unreadable.
