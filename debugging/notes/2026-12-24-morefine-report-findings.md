---
type: advice
job: advisor
observed_at: 2026-12-24T19:33:56-06:00
updated: 2026-12-24
as_of: 2026-12-24
claim_status: draft
outcome: partial
matter: Morefine mini PC Windows 11 crash
prior: brain/notes/advice/2026-12-24-morefine-0x133-collector.md
sources:
  - conversation: >-
      Owner (2026-12-24): "look in z:/ for the folder with reports"
  - Z:/morefine-crash-report/Morefine-crash-report-20261224-191846.txt (51,276 bytes; copied to
    morefine-crash-report/received-2026-12-24/; sha256 2566692149c1ac4336237f1b368f0eb24efd9dfc6284f75621f21a9676c486b8)
  - Z:/morefine-crash-report/Morefine-minidumps/122026-40578-01.dmp (8,957,783 bytes; sha256 648d6bf06cd49ed38490a2a29496353f5ac5538ba5d57af204a5be7a52503075)
  - Z:/morefine-crash-report/Morefine-minidumps/122226-43125-01.dmp (9,362,284 bytes; sha256 9cf8df9269c95ec5cd818d8f6a2685d7c077a5c72dacf1d942255fb448962048)
  - Z:/morefine-crash-report/Morefine-minidumps/122426-47312-01.dmp (9,431,020 bytes; sha256 70e433d7922192f5d93aad4366fd719f922f3c7ec3e7163521e2bef1058a4810)
tags: [advice, windows11, crash, bugcheck, 0x133, watchdog, morefine, minidump]
---
# Advice: Morefine 0x133 report and minidumps received (preliminary)

## Bottom line

The collector ran elevated on the Morefine (`RYZEN-365`) and produced a full report plus three
minidumps (crashes of 12/20, 12/22, 12/24). All five recorded crashes are **0x133
(DPC_WATCHDOG_VIOLATION)** with identical parameters `(0, 0x500, 0x500, <nt address>)`; no WHEA
errors; crashes are not sleep/wake (`SleepInProgress=0`). Two strong leads stand out: the **AMD
Radeon iGPU driver** (recurring `AMD_WATCHDOG`/`WATCHDOG` live-dump events that cluster with
`llama-server.exe` crashes and started the day after GPU driver 32.0.32031.5009 dated 2026-12-12)
and the **NVMe/storage stack** (at least 25 `stornvme` Event 129 resets on `\Device\RaidPort0`
between 14:08 and 16:50 on 12/24, right before the 16:58 crash). Definitive culprit needs WinDbg
`!analyze -v` on the minidumps; WinDbg is not installed on this host and installing it needs owner
approval. `outcome: partial` until that is done.

## Received evidence (copied to workspace, hashes verified equal to Z:)

- `morefine-crash-report/received-2026-12-24/Morefine-crash-report-20261224-191846.txt` (51,276 B, sha256 `25666921...86b8`)
- `morefine-crash-report/received-2026-12-24/Morefine-minidumps/122026-40578-01.dmp` (8.96 MB, sha256 `648d6bf0...3075`)
- `.../122226-43125-01.dmp` (9.36 MB, sha256 `9cf8df92...2048`)
- `.../122426-47312-01.dmp` (9.43 MB, sha256 `70e433d7...4810`)
- Collection ran as administrator; `C:\Windows\Minidump` had 5 dumps (1213, 1218, 1220, 1222, 1224);
  newest 3 copied.

## Verified from the report (observed 2026-12-24 19:18:46 -06:00 on the Morefine)

- Machine: Win Element **M900** (family M900, SKU 75) / Morefine BIOS
  `GPT.4xx.NPB020.V107.P8C1M0C15.02.Morefine` dated 2026-09-14; OS Windows 11 Pro build 26300
  (64-bit); Secure Boot True; VBS status 2, servicesRunning=2; hypervisor present.
- CPU: AMD Ryzen AI 9 365 w/ Radeon 880M (10C/20T, Family 26 Model 36); video controller reports
  **AMD Radeon(TM) 890M Graphics** (PCI 1002:150E), driver **32.0.32031.5009, 2026-12-12**.
- RAM: 2 x 48 GB Micron CT48G56C46S5.C16C, rated 5600 and trained at 5600 MT/s; 91.6 GB usable.
  Pagefile fixed 32768 MB on C: (`AutomaticManagedPagefile=False`).
- Disks: NX-2TB 2280 NVMe (C:, boot, 1907.7 GB, firmware `GTd74529`, 282 GB free) and Seagate
  FireCuda 520 ZP500GM30002 (D: backups, firmware `STNSC014`); both Healthy; drivers Microsoft
  stornvme/storport; reliability: NX 44 C, FireCuda 37 C, Wear 0 reported.
- Network: Realtek Gaming 2.5GbE (driver 1125.31.50.603, 2026-06-02) up; Tailscale 0.14.0.0 up;
  no Wi-Fi adapter active. **Problem devices:** Network Controller `PCI\VEN_14C3&DEV_0717` Error
  (CM_PROB_FAILED_INSTALL) and Generic Bluetooth Adapter `USB\VID_0E8D&PID_0717` Error
  (CM_PROB_FAILED_POST_START) - MediaTek Wi-Fi/Bluetooth driver missing/failed (not 0x133 cause,
  separate fix).
- Crash dump config: `CrashDumpEnabled=3` (small memory dump), AutoReboot=0, MinidumpsCount=5.
- All 5 BugCheck 1001 events (`0x133`, params `0x0, 0x500, 0x500, 0xfffff8..63d0`):
  2026-12-13 04:52:12, 2026-12-18 10:17:59, 2026-12-20 09:50:40, 2026-12-22 21:01:01,
  2026-12-24 16:58:32 (Kernel-Power 41 shortly before each; param4 ends 0x63d0 every time at the
  same kernel offset; User complained screen hangs after 100%).
- **Storage errors:** at least 25 events on 12/24, newest shown 14:08:51 -> 16:50:24:
  `stornvme 129 Warning: Reset to device, \Device\RaidPort0, was issued.` repeatedly every
  1-3 minutes; crash followed at 16:52-16:58.
- **AMD watchdog / GPU:** LiveKernelReports (last 30 days) include `AMD_WATCHDOG\AMD_WATCHDOG-*.dmp`
  (3.8 MB each) + `WATCHDOG\WATCHDOG-*.dmp` (0.6 MB) pairs at 2026-12-13 17:39, 2026-12-17 20:35-36,
  2026-12-22 18:43-44, 2026-12-24 16:39-40; root `WATCHDOG-20261213-1739.dmp` 4447.6 MB.
- **llama-server.exe crashes** (Application Error 1000, faulting module KERNELBASE.dll, exception
  truncated 0xe0...): 12/16 17:32, 12/17 20:36:56, 12/22 18:44:12, 12/24 16:40:11 - within seconds
  to minutes of the AMD watchdog live dumps on 12/17, 12/22, 12/24.
- **Software timeline:** Windows installed 2026-11-25; AMD chipset 8.11.26.148 installed 12/4;
  AMD Software 26.12.1 / GPU driver dated 12/12 (software entries installed 12/16); first crash
  12/13 04:52. Installed: AMD Crash Defender 26.20.0.3, Ollama 0.40.25 (12/20), LM Studio 0.4.27,
  Comfy Desktop, Acronis True Image/Cyber Protect (file_protector/virtual_file/tib_mounter/snapman/
  fltsrv/volume_tracker/file_tracker drivers), Tailscale 1.104.7, WireGuard 1.1.1, qBittorrent,
  Brave, Intel Driver & Support Assistant, Task Manager TMOG, PuTTY, LibreOffice, etc.
- Updates: KB5143899 (2026-12 Update, 26300.10253) installed 12/20 10:34 (after the 12/20 09:50
  crash); KB5135565/KB5137299 installed 12/9; KB5121794 installed 11/25. Defender definition updates
  only otherwise. Not a Windows-update correlation.
- Power: only S0 Low Power Idle (Modern Standby) available; S3/Hibernate/Fast Startup unavailable
  (HiberbootEnabled=0, HibernateEnabled=0); `powercfg /lastwake` none; Kernel-Power 41
  SleepInProgress=0 for all crashes (not wake-related).
- No WHEA-Logger events in last 30 days. No display TDR (provider Display) events in last 30 days.

## Minidump inspection (local, read-only, preliminary)

- Dumps are kernel `PAGEDU64` dumps. Parsed headers confirm BugCheckCode 0x133 and the same four
  parameters at offsets 0x38/0x40-0x58.
- 12/24 dump: a triage region with per-processor DPC trace records (24-byte records: routine
  pointer + two timestamps) exists for 10 regions in the table; the freshest region's 32 records are
  exclusively AMD display stack routines: `amdkmdag.sys+0xa1b70` (10), `amdkmdag.sys+0x5c0930` (1),
  `dxgkrnl.sys+0xd830` (18), `amdfendr.sys+0x12cb0` (2), `ntoskrnl.exe+0x458810` (2); this region's
  last timestamp is far later (minutes) than every other region's newest record. Other regions
  contain stornvme/storport DPC records, tcpip/Ndu, etc., with max recorded durations around
  100-440k timestamp ticks.
- 12/22 dump: DPC-trace regions are dominated by nt/tcpip/Ndu/symcryptk/amdfendr; no amdkmdag DPC
  records in the triage table. 12/20 dump: a large stack-like region is full of Acronis
  snapshot/filter driver frames (file_protector, virtual_file, tib_mounter, snapman, fltsrv,
  volume_tracker, file_tracker, afd, nt) - context not yet interpreted.
- **Uncertainty:** these parser observations are unverified without symbols/WinDbg. They support
  the GPU-driver lead on 12/24 but do not by themselves prove which DPC stalled.

## View and next step

Ranked hypotheses: (1) AMD Radeon 890M graphics driver / Vulkan workload DPC stall (temporal
correlation: driver dated 12/12, first crash 12/13; AMD_WATCHDOG + WATCHDOG live dumps + llama-server
crashes before the 12/22 and 12/24 crashes; 12/24 DPC trace all AMD GPU); (2) NVMe/storage stack
(stornvme resets on RaidPort0, likely NX-2TB boot drive) causing DPC stall or contributing to the
100%-hang; could be secondary to platform/firmware. Memory is at rated 5600 for both 48 GB modules;
no WHEA errors seen, lower priority.

To confirm and name the faulting module, WinDbg (`!analyze -v`) is needed on the three dumps (and
optionally the smaller `AMD_WATCHDOG`/`WATCHDOG` live dumps from `C:\Windows\LiveKernelReports`).
WinDbg is not present on this host; installing `Microsoft.WinDbg` via winget requires explicit
owner approval (software install). No install attempted.

## Outcome and persistence

`outcome: partial` - report and 3 dumps received, copied, hash-verified, and report facts extracted;
dump symbol analysis pending owner approval to install WinDbg. Authoritative files: this note and
`morefine-crash-report/received-2026-12-24/`.
