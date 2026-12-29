# NIAH (Needle In A Haystack) - system scan, report, and tested fixes

**NIAH** stands for **Needle In A Haystack**.

NIAH scans the computer it is installed on, reports problems with a
recommendation for each one, and asks before applying an automatic fix. Every
automatic fix is first rehearsed in a temporary folder named `niah`. If that
rehearsal fails, the real system is not touched.

## Install

Run the platform installer; it pulls NIAH from the GitHub `niah` branch,
checks dependencies, and asks permission before installing any missing
program (Python 3.7+ is required; `smartctl` is optional). See
[`INSTALL.md`](INSTALL.md).

Double-click `install.bat` (or run it from a terminal):

```bat
install.bat
```

Linux / macOS:

```bash
bash install.sh
bash install.mac
```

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

`niah.py` runs directly with Python 3.7+ and uses only the standard library on
Windows, Linux, and macOS. The same Python code and fix framework run on all
three platforms; each platform uses its own read-only probe.

## What a scan checks

| Check | Platform | What it reports | Recommendation / fix |
| --- | --- | --- | --- |
| Pending reboot | Windows / Linux | Windows CBS/Windows Update/pending renames; Linux `/var/run/reboot-required` | Restart when convenient (manual) |
| Disk/volume health | Windows / Linux / macOS | Windows physical disk health; Linux `smartctl` health; macOS `diskutil` SMART failure | Back up, check cables/firmware, vendor diagnostics (manual) |
| Free disk space | Windows / Linux / macOS | Windows fixed volumes; Linux real mounts (`/proc/self/mounts` + `statvfs`); macOS `df -Pk`; below 10% free (below 5% is an error) | Free space / clean up (manual) |
| Problem devices | Windows | Device Manager error codes from `Win32_PnPEntity` | Update/reinstall the device driver (manual) |
| Stopped automatic services | Windows | Automatic services not running | Review and start in `services.msc` (manual) |
| Failed systemd units | Linux | `systemctl --failed` units | `systemctl status` / `journalctl -xeu` (manual) |
| Windows Time | Windows | `W32Time` stopped or disabled | `net start w32time` / `w32tm /resync` (manual) |
| Time sync | Linux | `timedatectl` reports `NTPSynchronized=no` | `sudo timedatectl set-ntp true` (manual) |
| System event log | Windows | Critical/error events in the last 7 days (capped at 300) | Inspect repeated provider + event ID (manual) |
| Journal errors | Linux | `journalctl -p err..emerg` entries in the last 7 days (capped at 300) | Review with `journalctl` (manual) |
| Crash reports | Linux / macOS | Recent `/var/crash` files (Linux) or DiagnosticReports `.crash`/`.ips`/`.diag` files (macOS) | Inspect report, update app/OS (manual) |
| Microsoft Defender | Windows | Disabled AV, real-time protection off, signatures older than 7 days | Turn on in Windows Security / update signatures (manual) |
| Stale temp files | Windows / Linux / macOS | Files older than 7 days (default threshold 100 MB or 500 files) | **Auto-fix `clean-temp`** |
| DNS lookup | Windows / Linux / macOS | Lookup of `www.msftconnecttest.com` fails | Check connection/DNS; **auto-fix `flush-dns`** first |

Additional facts in the report: hostname, OS, admin status, memory, latest
hotfix (Windows), active adapters, and the sandbox path. Every platform probe
is read-only: no registry writes, service changes, file deletion, or uploads.

### Platform requirements

| Platform | Launcher | Probe dependencies |
| --- | --- | --- |
| Windows | `niah.bat` (or `py -3 niah.py`) | PowerShell 5.1+ (built in) for `niah-probe.ps1`; deep checks use built-in CIM, Event Log, Storage, Defender cmdlets |
| Linux | `./niah.sh` (or `python3 niah.py`) | Python 3.7+ stdlib; optional `smartctl`, `systemctl`, `timedatectl`, `journalctl`, `resolvectl`/`systemd-resolve` — missing tools are skipped, not errors |
| macOS | `bash niah.mac` (or `python3 niah.py`) | Python 3.7+ stdlib (Xcode CLT, Homebrew, or python.org); built-in `df`, `sysctl`, `diskutil`, `vm_stat`, `dscacheutil`/`killall` |

On Linux/macOS, if an optional tool is unavailable or permissions block it,
that check is skipped and the rest of the scan still runs. On all platforms
the `clean-temp` and `flush-dns` fixes work portably; `flush-dns` uses
`ipconfig /flushdns` on Windows, `resolvectl flush-caches` /
`systemd-resolve --flush-caches` on Linux, and `dscacheutil -flushcache` plus
`killall -HUP mDNSResponder` on macOS.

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
- Platform-specific tools that are not installed or need root (for example
  `smartctl` or `journalctl` access) are skipped gracefully; they never abort
  the scan.
- `--temp-min-mb 0` lowers the stale-temp threshold to zero for testing.
- macOS uses `bash niah.mac` (or `python3 niah.py`) because `.mac` files are
  plain bash scripts; Linux uses `./niah.sh`; Windows uses `niah.bat`.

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
handling, stale-temp scan skipping the sandbox, report content, platform
detection for Windows/Linux/macOS, Linux/macOS probe parsing (`/etc/os-release`,
`/proc/meminfo`, `journalctl`, `df`, `vm_stat`), and simulated Linux/macOS
scans producing platform-appropriate findings and recommendations.
