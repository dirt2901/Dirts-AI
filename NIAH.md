# NIAH - system scan, report, and tested fixes

NIAH scans the computer it is installed on, reports problems with a
recommendation for each one, and asks before applying an automatic fix. Every
automatic fix is first rehearsed in a temporary folder named `niah`. If that
rehearsal fails, the real system is not touched.

## Quick start

```bat
niah.bat
niah.bat --dry-run
niah.bat --report report.txt
niah.bat --apply clean-temp
```

Linux / macOS:

```bash
./niah.sh
bash niah.mac --dry-run
```

`niah.py` runs directly with Python 3.7+ and uses only the standard library.

## What a scan checks

| Check | Platform | What it reports | Recommendation / fix |
| --- | --- | --- | --- |
| Pending reboot | Windows | CBS reboot pending, Windows Update reboot required, pending file renames | Restart when convenient (manual) |
| Disk/volume health | Windows | Physical disk health not `Healthy` | Back up, check cables/firmware, vendor diagnostics (manual) |
| Free disk space | Windows / POSIX | Fixed volumes below 10% free (below 5% is an error) | Free space, Disk Cleanup (manual) |
| Problem devices | Windows | Device Manager error codes from `Win32_PnPEntity` | Update/reinstall the device driver (manual) |
| Stopped automatic services | Windows | Automatic services not running | Review and start in `services.msc` (manual) |
| Windows Time | Windows | `W32Time` stopped or disabled | `net start w32time` / `w32tm /resync` (manual) |
| System event log | Windows | Critical/error events in the last 7 days (capped at 300) | Inspect repeated provider + event ID (manual) |
| Microsoft Defender | Windows | Disabled AV, real-time protection off, signatures older than 7 days | Turn on in Windows Security / update signatures (manual) |
| Stale temp files | All | Files older than 7 days (default threshold 100 MB or 500 files) | **Auto-fix `clean-temp`** |
| DNS lookup | All | Lookup of `www.msftconnecttest.com` fails | Check connection/DNS; **auto-fix `flush-dns`** first |

Additional facts in the report: hostname, OS, admin status, memory, latest
hotfix, active adapters, and the sandbox path. The Windows probe
(`niah-probe.ps1`) is read-only: no registry writes, service changes, file
deletion, or uploads.

## Automatic fixes and the sandbox safety net

Automatic fixes currently available:

| Fix id | What it does | Sandbox rehearsal |
| --- | --- | --- |
| `clean-temp` | Deletes regular files older than `--temp-days` (default 7) in the user temp folder. Never deletes symlinks or non-regular files; locked files are skipped. | Creates a fixture temp tree inside the sandbox with an old file, nested old file, fresh file, and a protected subfolder; runs the same deletion logic and verifies only the old unprotected files vanished. |
| `flush-dns` | Flushes the OS DNS resolver cache (Windows `ipconfig /flushdns`; `resolvectl`/`systemd-resolve` on Linux; `dscacheutil` + `mDNSResponder` on macOS). | Runs the flush command from inside the sandbox folder and requires exit code 0. |

How a fix is applied:

1. Scan finds an issue and links it to a fix id.
2. Report lists the finding, recommendation, and auto-fix.
3. User is asked `Apply this fix after testing it in the sandbox? [y/N]`.
4. NIAH creates a fresh folder under the sandbox root
   (`<system temp>/niah/<fix-id>-<timestamp>/`; on Windows typically
   `C:\Users\dirt\AppData\Local\Temp\niah\`), or the path given by
   `--sandbox` (still always named `niah`).
5. The fix's rehearsal runs there. **FAIL -> nothing is applied.**
6. On PASS, the fix is applied to the real system and the result is printed.

`--dry-run` runs steps 1-5 and never applies. `--apply <id>` selects one fix.
`--yes` applies all recommended fixes after their rehearsals pass. In a
non-interactive shell without `--apply`/`--yes`, NIAH reports only and changes
nothing.

### Options

| Option | Meaning |
| --- | --- |
| `--sandbox PATH` | Parent folder for the `niah` sandbox (default: system temp) |
| `--report PATH` | Also write the report to a text file |
| `--dry-run` | Rehearse recommended fixes in the sandbox; never apply |
| `--apply ID[,ID]` | Apply only named auto-fix ids (still rehearsed first) |
| `--yes` | Apply every recommended auto-fix after rehearsal passes |
| `--no-fix` | Scan and report only |
| `--temp-days N` | Age threshold for stale temp files (default 7) |
| `--temp-min-mb N` | Minimum stale-temp size in MB to trigger the finding (default 100) |

## Limits and safety notes

- NIAH is conservative: anything that cannot be safely rehearsed or undone
  (driver changes, BIOS/firmware, service changes, chkdsk, Defender changes)
  is reported as a recommendation, not applied automatically.
- The scan never modifies system state. Only an accepted automatic fix changes
  anything, and only after a passing sandbox rehearsal.
- Raw evidence and private data are not uploaded anywhere.
- Deep Windows checks require PowerShell 5.1+ (built in). Linux/macOS scans
  cover the portable checks only.
- `--temp-min-mb 0` lowers the stale-temp threshold to zero for testing.

## Files

| File | Purpose |
| --- | --- |
| `niah.py` | Scanner, report, fix framework, sandbox rehearsal runner |
| `niah-probe.ps1` | Read-only Windows data probe |
| `niah.bat` / `niah.sh` / `niah.mac` | Platform launchers |
| `test-niah.py` | Self-tests (`python test-niah.py`) |
| `NIAH.md` | This guide |

## Self-tests

```powershell
python test-niah.py
```

Tests cover the sandbox path naming, clean-temp rehearsal (old removed, new
kept, protected folder untouched), real deletion safety, blocked apply after a
failed rehearsal, dry-run not touching real files, DNS rehearsal command
handling, stale-temp scan skipping the sandbox, and report content.
