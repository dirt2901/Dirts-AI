# Debugging archive

Copies of the debugging scripts, reports, and findings produced in earlier
sessions. The original files remain in place; these are working snapshots for
the `niah` project.

## Contents

| Folder | What it is | Source |
| --- | --- | --- |
| `network-download/` | Portable Windows network-download diagnostic (`Network-Diag.bat`, `network-diag.ps1`, README) plus the RYZEN5600GT report from 2026-12-28. Tests adapters, routes, DNS, TCP/MTU, ping, download attempts with per-second timeline and pause/stall detection, and optional `-CopySource` file-copy replay. | `Z:\niah` |
| `network-copy-test/` | `test2` copy/download replay script and RYZEN5600GT report from 2026-12-28 (real download to Downloads with live progress, retries, SHA-256 verification, WLAN/event capture). | `Z:\niah` |
| `wifi-driver/` | `Update-WiFi-Driver` script, README, and RYZEN5600GT install report (MediaTek RZ616 driver 3.6.0.1434; handles `pnputil` exit code 3010 as reboot-required success). | `Z:\niah` |
| `morefine-crash/` | Morefine mini PC Windows 11 `0x133` DPC watchdog crash investigation: read-only collectors, `README.md`, received crash report, WinDbg/CDB `!analyze` outputs, evidence manifest, and exploratory minidump-analysis scripts (`scratch-analysis/`). | `C:\Users\dirt\chief\folder-chief-main\morefine-crash-report` and `scratch\` |
| `morefine-fixes/` | Follow-up remediation deliverables: step 2 NVMe/storage checks + reports, step 3 isolation-test instructions, step 5 Wi-Fi/Bluetooth driver check/fix. | `C:\Users\dirt\chief\folder-chief-main\morefine-fixes` |
| `drive-mover/` | Interactive Robocopy drive-to-drive mover (`Move-Drive.bat`, `Move-Drive.ps1`, README) created during the Explorer "Unknown Hard Error" file-transfer investigation. | `C:\Users\dirt\chief\folder-chief-main\drive-mover` |
| `notes/` | Chief advice/decision notes capturing debugging findings: Morefine crash analysis, Ollama iGPU/Intel Arc 500 guidance, RYZEN5600GT network findings. | `C:\Users\dirt\chief\folder-chief-main\brain\notes\advice` and `decisions` |

## Key findings in this archive

- **Morefine 0x133 crashes**: WinDbg attributed two crashes directly to
  `stornvme!ControllerReset`; event logs showed 120 `stornvme` Event 129 resets
  between 12/04 and 12/24. AMD/GPU live watchdog dumps followed storage resets,
  so the NX-2TB NVMe drive/slot was treated as the primary suspect. See
  `notes/2026-12-24-morefine-all-dumps-conclusion.md`.
- **RYZEN5600GT download stalls**: the 2026-12-28 diagnostic did not reproduce
  the stall (3 × 50 MB downloads at ~30 MB/s); `test2` download of
  `CinebenchR23.zip` succeeded. Strongest lead was the MediaTek RZ616 Wi-Fi
  driver; 3.6.0.1434 was installed (reboot required). See
  `notes/2026-12-28-ryzen5600gt-network-diagnostic-findings.md` and the reports
  in the `network-*`/`wifi-driver` folders.

## Intentionally not copied

- Raw minidumps (`*.dmp`) and Windows event logs (`*.evtx`) from the Morefine
  investigation (~105 MB total) are binary evidence and were left at
  `C:\Users\dirt\chief\folder-chief-main\morefine-crash-report\received-2026-12-24\`.
  The text reports, CDB analysis outputs, and `EVIDENCE-MANIFEST.txt` are
  included here.
- Unrelated scratch experiments, benchmark harnesses, and Chief workspace files
  are not part of this archive.
