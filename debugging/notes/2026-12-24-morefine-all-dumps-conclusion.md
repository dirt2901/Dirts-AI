---
type: advice
job: advisor
observed_at: 2026-12-24T20:03:11-06:00
updated: 2026-12-24
as_of: 2026-12-24
claim_status: draft
outcome: done
matter: Morefine mini PC Windows 11 crash
prior: brain/notes/advice/2026-12-24-morefine-windbg-first-pass.md
sources:
  - Z:/morefine-crash-report/Morefine-evidence-20261224-195720/ (22 files, 82,716,214 bytes; copied to
    morefine-crash-report/received-2026-12-24/Morefine-evidence-20261224-195720/ with 0 SHA-256 mismatches)
  - EventLogs/System.evtx, Application.evtx, Kernel-PnP_Configuration.evtx, Ntfs_Operational.evtx,
    StorPort_Operational.evtx, WindowsUpdateClient_Operational.evtx
  - Minidumps/ (5 dumps: 12/13, 12/18, 12/20, 12/22, 12/24); LiveKernelReports/ (10 dumps)
  - WinDbg cdb outputs in morefine-crash-report/received-2026-12-24/analysis/ (cdb_1213.txt, cdb_1218.txt,
    cdb_1226.txt, cdb_1222.txt, cdb_1224.txt, cdb_live_summary.txt, cdb_amdwatchdog_1224.txt,
    cdb_watchdog_1224_1639.txt, cdb_watchdog_1224_1640.txt)
tags: [advice, windows11, bugcheck, 0x133, watchdog, morefine, windbg, stornvme, nvme]
---
# Advice: Morefine 0x133 crashes - all dumps and logs analyzed

## Bottom line

The confirmed fault is the **NVMe storage stack: `stornvme.sys` controller reset path**. WinDbg
attributes two of the five 0x133 crashes directly to **`stornvme!ControllerReset`** (stuck in
`KeStallExecutionProcessor` long enough to trip the single-DPC watchdog): the 12/13 and 12/20
crashes. The event logs show **120 `stornvme` Event 129 resets on `\Device\RaidPort0`** between
12/04 and 12/24, including clusters in the 24 h before every crash (3, 12, 4, 7 and 32 resets).
All ten AMD/GPU live watchdog dumps (TDR codes 0x117/0x141 in `amdkmdag.sys+0x1c1900`) occur
**34-56 seconds after a stornvme reset**, so the GPU timeouts and `llama-server.exe` crashes are
most plausibly secondary to the storage resets (or a shared platform trigger), not an independent
GPU-driver root cause. Primary suspect: the **NX-2TB 2280 NVMe boot drive** (firmware `GTd74529`),
its slot/firmware/BIOS interaction, or the stornvme configuration.

## WinDbg results (cdb !analyze -v, symbols from msdl)

| Crash (boot log time) | Process | Failure bucket / driver | Notes |
|---|---|---|---|
| 12/13 04:52 | System | `0x133_OUT_OF_SYNC_PROCESSOR_stornvme!ControllerReset` | stack: `storport!RaidAdapterResetBus` -> `stornvme!NVMeControllerReset` -> `stornvme!ControllerReset+0x26a` -> `storport!StorDelayExecution` -> `nt!KeStallExecutionProcessor` -> `nt!HalpTimerStallExecutionProcessor` |
| 12/18 10:17 | System | `0x133_DPC_nt!KeAccumulateTicks` | clock-interrupt stack only; no third-party driver named |
| 12/20 09:50 | System | `0x133_OUT_OF_SYNC_PROCESSOR_stornvme!ControllerReset` | same stornvme stack as 12/13 |
| 12/22 21:00 | mms_mini.exe | `0x133_DPC_nt!KeAccumulateTicks` | clock-interrupt stack only; no third-party driver named |
| 12/24 16:58 | llama-server.exe | `0x133_DPC_nt!KeAccumulateTicks` | clock-interrupt stack; freshest DPC trace region was AMD display DPCs (`dxgkrnl!DpiFdoDpcForIsr`, `amdkmdag.sys`, `amdfendr.sys`) |

All five: `DPC_WATCHDOG_VIOLATION (0x133)`, `SINGLE_DPC_TIMEOUT_EXCEEDED`, Arg1=0, Arg2=0x500,
Arg3=0x500, Arg4=`nt!KeDpcWatchdogProfileGlobalTriageBlock`. Actual unexpected-shutdown times from
Event 6008 were: 12/12 21:07:15, 12/17 21:37:59, 12/20 09:09:11, 12/22 20:53:43, 12/24 16:52:27.

## LiveKernelReports (10 dumps)

- 4 x `AMD_WATCHDOG\AMD_WATCHDOG-*.dmp` (12/13 17:39, 12/17 20:35, 12/22 18:43, 12/24 16:39): bugcheck
  `0xA1000001`, `SYMBOL_NAME amdfendr+0x615a4`, `IMAGE_NAME amdfendr.sys`, bucket
  `LKD_0xA1000001_amdfendr!unknown_function` - AMD fence/defender watchdog event.
- 6 x `WATCHDOG\WATCHDOG-*.dmp` (pairs around those times): bugcheck `0x141`
  (VIDEO_ENGINE_TIMEOUT_DETECTED) or `0x117` (VIDEO_TDR_TIMEOUT_DETECTED), responsible module
  `amdkmdag.sys+0x1c1900`, bucket `LKD_0x141_IMAGE_amdkmdag.sys` / `LKD_0x117_IMAGE_amdkmdag.sys`.
- Timing relative to stornvme resets: 12/13 reset 17:38:31 -> AMD dump 17:39:05 (34 s); 12/17 reset
  20:35:15 -> dump 20:35:59 (44 s); 12/22 resets 18:41:38/18:42:33 -> dump 18:43:25 (~52 s); 12/24
  reset 16:38:38 -> dump 16:39:34 (~56 s). GPU TDRs consistently follow storage resets.

## Event logs (exported EVTX, 11/25-12/24)

- `stornvme` Event 129 ("Reset to device, \Device\RaidPort0, was issued."): **120 events**, from
  12/04 22:21 to 12/24 16:50. Per-day counts: 12/4=3, 12/5=12, 12/6=4, 12/7=9, 12/9=6, 12/12=3,
  12/13=5, 12/15=4, 12/17=13, 12/18=8, 12/20=8, 12/22=13, 12/23=2, 12/24=30.
- Resets before each crash's 24h window: 12/12 crash: 3 (21:01:22, 21:02:24, 21:06:34 -> crash 21:07:15);
  12/17 crash: 12 (last 20:35:15); 12/20 crash: 4 (07:43-07:57, crash 09:09); 12/22 crash: 7 (last 20:04:10,
  crash 20:53:43); 12/24 crash: 32, 30 of them 13:51-16:50 (last 16:50:24 -> crash 16:52:27).
- Other storage: `disk 51` paging warnings 22 (mostly 12/17 14:31:59 on Harddisk2), `disk 153` 1
  (11/28), Ntfs Operational 262 warnings id 147 + 1 id 157, StorPort Operational log empty; no WHEA
  events. `volmgr 162` dump-file generation succeeded for all 5 crashes.
- Repeat nuisance: 24 BTHUSB 17 Bluetooth adapter failures; 50 Kernel-PnP 219 driver load failures
  (WUDFRd / USB devices); missing MediaTek Wi-Fi `PCI\VEN_14C3&DEV_0717` and Bluetooth
  `USB\VID_0E8D&PID_0717` drivers (separate, not 0x133 cause).
- Timeline: Windows installed 11/25; AMD chipset driver files configured by Kernel-PnP 12/04
  11:59-13:32; first stornvme reset 12/04 22:21; AMD GPU driver 32.0.32031.5009 dated 12/12; first
  crash 12/12 21:07 (logged 12/13 04:52).

## Diagnosis and recommended action

1. **Treat the NX-2TB 2280 NVMe boot drive (`C:`, firmware `GTd74529`) or its slot/link as the
   primary fault.** Back up the drive now. Check with the drive vendor for NVMe firmware; reseat
   the M.2; update the Morefine BIOS (`GPT.4xx.NPB020.V107.P8C1M0C15.02.Morefine`, 2026-09-14) if a
   newer release exists; try BIOS defaults / disable PCIe ASPM (and any aggressive power saving)
   for the NVMe slot. Best isolation test: clone Windows to a known-good NVMe (e.g., the Seagate
   FireCuda 520, or a spare) or temporarily install Windows on the FireCuda and see whether Event
   129 and 0x133 stop. If they stop, the NX-2TB drive/firmware is the culprit; if they continue on
   the other drive, check BIOS/slot/stornvme.
2. Do **not** start by changing GPU drivers - the AMD TDRs occur right after storage resets and
   are likely secondary. After the storage issue is fixed, if llama-server/GPU TDRs persist without
   stornvme resets, then update/roll back the AMD Radeon 890M driver.
3. Fix the missing MediaTek Wi-Fi/Bluetooth drivers separately.

## Outcome and persistence

`outcome: done` - all available evidence analyzed (5 minidumps + 10 live dumps + full event logs);
root cause confirmed to be NVMe/stornvme controller reset path for 2 crashes and strongly supported
as the common upstream cause of the rest; remaining owner action is hardware/BIOS remediation.
