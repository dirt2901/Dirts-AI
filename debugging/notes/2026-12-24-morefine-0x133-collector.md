---
type: advice
job: advisor
observed_at: 2026-12-24T17:12:43-06:00
updated: 2026-12-24
as_of: 2026-12-24
claim_status: draft
outcome: partial
matter: Morefine mini PC Windows 11 crash
prior: brain/notes/advice/2026-12-24-morefine-watchdog-0x144.md
sources:
  - conversation: >-
      Owner follow-up (2026-12-24): "it was x133, make me a script that collects the info you need
      and save it in a text file so I can run it on the Morefine and come back with the results of
      the tests."
  - morefine-crash-report/collect-morefine-crash-info.ps1 (written 2026-12-24)
  - morefine-crash-report/Collect-Morefine-Crash-Info.bat (written 2026-12-24)
  - morefine-crash-report/README.md (written 2026-12-24)
  - local test run 2026-12-24 on this session's GEEKOM A7 Max host (not the Morefine)
tags: [advice, windows11, crash, bugcheck, 0x133, watchdog, minipc, morefine, collector]
---
# Advice follow-up: Morefine 0x133 (DPC_WATCHDOG_VIOLATION) diagnostic collector

## Bottom line

Owner confirmed the stop code is **0x133 (DPC_WATCHDOG_VIOLATION)**. A read-only collector is ready
at `morefine-crash-report/`: copy the folder to the Morefine, double-click
`Collect-Morefine-Crash-Info.bat`, accept the UAC prompt, then bring back the generated
`Morefine-crash-report-*.txt` (and the `Morefine-minidumps` folder the script creates if minidumps
exist). No Morefine crash data has been collected yet, so the specific faulting driver is still
unidentified.

## Owner update / correction

- Owner (2026-12-24, this session): "it was x133, make me a script that collects the info you need
  and save it in a text file so I can run it on the Morefine and come back with the results of
  the tests."
- This confirms **DPC_WATCHDOG_VIOLATION (0x133)** and supersedes the earlier ambiguity in
  `brain/notes/advice/2026-12-24-morefine-watchdog-0x144.md` (which asked to confirm 0x133 vs 0x144).
  The 0x144 branch is no longer the working hypothesis.

## Deliverable

- Folder: `morefine-crash-report/`
  - `Collect-Morefine-Crash-Info.bat` - launcher; requests elevation via UAC for dump/disk health,
    falls back to non-admin collection if elevation is declined (`MF_NO_ELEVATE=1` test hook).
  - `collect-morefine-crash-info.ps1` - Windows PowerShell 5.1 compatible, read-only outside the
    output folder; writes only the report `.txt` and optional copied minidumps beside the script.
  - `README.md` - run steps, what it collects, safety notes.
- Report sections (single text file `Morefine-crash-report-YYYYMMDD-HHMMSS.txt`): at-a-glance
  summary; system/BIOS/board/OS; CPU; RAM modules + trained speed + pagefile; GPU/display drivers +
  TDR events; disks/volumes/firmware/reliability/disk errors; network adapters + enabled NDIS
  bindings/filters + Bluetooth + Hyper-V switches; other non-Microsoft drivers + problem devices +
  newest drivers; CrashControl/minidump/MEMORY.DMP/LiveKernelReports; BugCheck 1001,
  Kernel-Power 41, EventLog 6008, WHEA-Logger, recent System critical/errors, Application
  Error/Hang; power/sleep (`powercfg /a`, `/getactivescheme`, `/lastwake`, hibernation/fast-startup
  values); hotfixes, Windows Update events, installed programs, running processes; collection notes.
- For 0x133 the high-value fields are: BugCheck 1001 message + parameters, GPU/display driver
  version/date, Wi-Fi/Ethernet/Bluetooth driver versions and NDIS filters, BIOS/EC version, chipset/
  other third-party drivers, NVMe model/firmware, dump setting, enabled sleep states (S0 Modern
  Standby), 96 GB configuration speed, recent updates/VPN/virtualization/AI tools.
- Optional minidumps: up to 3 newest `C:\Windows\Minidump\*.dmp` (<=100 MB each) are copied to
  `Morefine-minidumps\` beside the report for WinDbg `!analyze -v` later.

## Implementation evidence (self-run checks, not independent acceptance)

- PowerShell 5.1 parser: `PARSE OK` for `collect-morefine-crash-info.ps1` (final version 2026-12-24).
- Functional test run on this session's host (GEEKOM A7 Max, not the Morefine), non-admin, twice
  (17:10 and 17:12 local): completed all 12 sections; report ~48-49 KB; no section-collection
  errors. Non-admin gaps behaved as designed: `C:\Windows\Minidump` denied with "run as
  administrator" guidance, Hyper-V switches denied with guidance, storage reliability counters
  showed "unavailable (run as administrator...)".
- `.bat` non-elevated fallback path tested with `MF_NO_ELEVATE=1`: ran the script, printed report
  path and done message, paused; generated test report removed afterwards.
- Elevation/UAC path of the `.bat` was not executed locally (to avoid a UAC prompt on this host) -
  unverified until run on the Morefine; non-admin fallback covers failure to elevate.
- Workspace left clean: deliverable folder contains only `Collect-Morefine-Crash-Info.bat`,
  `collect-morefine-crash-info.ps1`, `README.md`; scratch test outputs removed.

## View and next step

Copy `morefine-crash-report/` to the Morefine, double-click
`Collect-Morefine-Crash-Info.bat`, accept UAC, wait for "Done", then copy
`Morefine-crash-report-*.txt` and `Morefine-minidumps/` (if present) back into this workspace and
tell Chief. With the report + minidump, run `!analyze -v` on the dump (the `MODULE_NAME` /
`IMAGE_NAME` usually names the 0x133 culprit) and correlate with the recent crash times, driver
dates, display TDR/storage/WHEA events, and the memory/BIOS details. Then pick the single driver/
BIOS update or test to run next.

## Outcome and persistence

`outcome: partial` - collector built and self-tested on the wrong machine (GEEKOM, non-admin);
Morefine results are pending owner run. Authoritative files: this note plus `morefine-crash-report/`.
Companion recall receipt: `brain/notes/advice/2026-12-24-morefine-0x133-collector-recall.md`.
