---
type: advice
job: advisor
observed_at: 2026-12-24T19:47:51-06:00
updated: 2026-12-24
as_of: 2026-12-24
claim_status: draft
outcome: partial
matter: Morefine mini PC Windows 11 crash
prior: brain/notes/advice/2026-12-24-morefine-report-findings.md
sources:
  - Owner approval (2026-12-24, in-conversation): "write a script ... save it to the Z:/ folder as before. Install windbg on this machine."
  - WinDbg 1.2612.1001.0 installed via winget (Microsoft.WinDbg); cdb outputs saved in
    morefine-crash-report/received-2026-12-24/analysis/ (cdb_122026.txt, cdb_122226.txt, cdb_1224.txt,
    cdb_triage_1224.txt, cdb_syms_1224.txt, cdb_1222_dpcs.txt)
  - morefine-crash-report/received-2026-12-24/Morefine-minidumps/*.dmp (received earlier, hashes in prior note)
tags: [advice, windows11, bugcheck, 0x133, watchdog, morefine, windbg]
---
# Advice: Morefine 0x133 - first WinDbg pass and stage-2 evidence script

## Bottom line

WinDbg is installed on this host and the three minidumps were analyzed with `!analyze -v`.
**The 12/20 crash is directly attributed by WinDbg to `stornvme!ControllerReset`** (NVMe controller
reset path), matching the 25+ `stornvme 129` resets on `\Device\RaidPort0` in the report. The 12/22
and 12/24 dumps hit the same 0x133 single-DPC watchdog but the mini dump stack only shows the
clock-interrupt watchdog path (`nt!KeAccumulateTicks`), so WinDbg does not name the driver there;
12/24 was in process `llama-server.exe` and its freshest DPC trace records are AMD display-driver
DPCs (`dxgkrnl!DpiFdoDpcForIsr`, `amdkmdag.sys`, `amdfendr.sys`). A stage-2 collector script is
ready and copied to `Z:\morefine-crash-report` to gather **all 5 minidumps**, small LiveKernelReports
dumps, and full event logs into one folder for the next pass.

## WinDbg results (verified via cdb `!analyze -v`, symbols from msdl)

- **Infrastructure:** installed `Microsoft.WinDbg` 1.2612.1001.0 via winget (MSIX, user scope, no
  UAC needed). `cdb.exe` lives at
  `C:\Program Files\WindowsApps\Microsoft.WinDbg_1.2612.1001.0_x64__8wekyb3d8bbwe\amd64\cdb.exe`;
  symbols cached under `C:\Users\dirt\AppData\Local\Temp\opencode\symbols`.
- **All three dumps:** `DPC_WATCHDOG_VIOLATION (0x133)`, `DPC_TIMEOUT_TYPE:
  SINGLE_DPC_TIMEOUT_EXCEEDED`, Arg1=0, Arg2=0x500, Arg3=0x500, Arg4 = pointer to
  `nt!KeDpcWatchdogProfileGlobalTriageBlock`.
- **122026-40578-01.dmp (crash 12/20 09:50):** PROCESS_NAME `System`;
  STACK_TEXT: `nt!IopProcessWorkItem` -> `nt!KeStallExecutionProcessor` ->
  `nt!HalpTimerStallExecutionProcessor` -> `stornvme!ControllerReset+0x26a` (symbols also show
  `nt!HalpTimerGetInternalData`). SYMBOL_NAME `stornvme!ControllerReset+26a`, MODULE_NAME
  `stornvme`, IMAGE_NAME `stornvme.sys`, FAILURE_BUCKET_ID
  `0x133_OUT_OF_SYNC_PROCESSOR_stornvme!ControllerReset`. This is a direct match to the storage
  resets in the report.
- **122226-43125-01.dmp (crash 12/22 21:00):** PROCESS_NAME `mms_mini.exe`; stack is the clock
  interrupt path (`nt!KeAccumulateTicks` -> `nt!KeClockInterruptNotify` ->
  `nt!KiCallInterruptServiceRoutine`); FAILURE_BUCKET_ID `0x133_DPC_nt!KeAccumulateTicks`; no
  third-party driver named. `!dpcs` shows only `nt!KiLogSingleDpcSoftTimeoutEvent` and
  `nt!KiDpcWatchdog`.
- **122426-47312-01.dmp (crash 12/24 16:58):** PROCESS_NAME `llama-server.exe`; same clock-interrupt
  stack and bucket `0x133_DPC_nt!KeAccumulateTicks`; no third-party driver in WinDbg stack.
  Preliminary local DPC-trace scan: freshest per-CPU 32-entry trace is `nt!PpmCheckPeriodicStart`,
  `dxgkrnl!DpiFdoDpcForIsr`, `amdkmdag.sys+0xa1b70` / `+0x5c0930`, `amdfendr.sys+0x12cb0`;
  `!dpcs` shows only watchdog DPCs.
- Report facts stand as previously recorded (5 crashes 12/13, 12/18, 12/20, 12/22, 12/24; all 0x133;
  >=25 stornvme 129 resets on 12/24 14:08-16:50; AMD_WATCHDOG/WATCHDOG live dumps near 12/17, 12/22,
  12/24; MediaTek Wi-Fi/Bluetooth drivers missing).

## View (updated with WinDbg)

The storage stack is now **confirmed for at least the 12/20 crash**: `stornvme!ControllerReset`
stalling in `KeStallExecutionProcessor` long enough to trip the single-DPC watchdog. Combined with
the 25+ Event 129 controller resets on 12/24, the primary suspect is the NVMe boot drive/controller
(NX-2TB 2280, firmware `GTd74529`) or its stornvme/firmware interaction. The AMD iGPU driver remains
a possible second contributor on 12/24 (llama-server + GPU DPC traces) but is not named by WinDbg.
Next evidence needed: the remaining two minidumps (12/13, 12/18), the small AMD_WATCHDOG/WATCHDOG
live dumps, and full System/Application `.evtx` logs; then re-run `!analyze -v` and inspect the
crash-time storage/GPU event sequences.

## Stage-2 evidence script (built, tested, copied to Z:)

- Files in workspace `morefine-crash-report/` and copied to `Z:\morefine-crash-report\` (SHA-256 match):
  - `Collect-Morefine-Evidence.bat` (964 B; self-elevates via UAC, `MF_NO_ELEVATE=1` test hook)
  - `collect-morefine-evidence.ps1` (12,140 B; PowerShell 5.1 compatible)
  - `README.md` (3,861 B; updated with stage-2 instructions)
- Run on Morefine: double-click `Collect-Morefine-Evidence.bat`, accept UAC. It creates
  `Morefine-evidence-YYYYMMDD-HHMMSS\` next to the script with:
  `Minidumps\` (all `*.dmp` from the registry MinidumpDir), `MEMORY.DMP` if present,
  `LiveKernelReports\` (all `*.dmp` <= 250 MB, preserving relative paths, e.g. `AMD_WATCHDOG\*.dmp`,
  `WATCHDOG\*.dmp`; larger files e.g. the 4.4 GB root dump listed `SKIPPED-LARGE`),
  `EventLogs\` (System, Application, Kernel-PnP Configuration, Ntfs Operational,
  WindowsUpdateClient Operational via `wevtutil epl`; StorPort Operational attempted if available),
  and `EVIDENCE-MANIFEST.txt` (CrashControl values, source->dest, byte size, SHA-256, mtime,
  skipped/errors). Read-only on the system; writes only the evidence folder.
- Local self-test on GEEKOM (non-admin): parser OK; ran end-to-end; exported 5 EVTX logs
  (System 7.1 MB, Application 6.1 MB, Kernel-PnP 1.1 MB, Ntfs 2.1 MB, WindowsUpdateClient 1.1 MB)
  and manifest; expected non-admin errors for `C:\Windows\Minidump` access denied and StorPort
  channel access denied; WHEA channel removed from list (WHEA events live in System log). Test
  output deleted. Elevated path/UAC will run on the Morefine.

## Outcome and persistence

`outcome: partial` - WinDbg installed and first pass completed (12/20 attributed to
`stornvme!ControllerReset`; 12/22 and 12/24 remain unidentified beyond clock-interrupt stack);
stage-2 script ready in workspace and `Z:\morefine-crash-report`. Awaiting owner run of the new
script on the Morefine and return of the evidence folder.
