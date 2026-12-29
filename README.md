# NIAH (Needle In A Haystack)

**NIAH** stands for **Needle In A Haystack**.

NIAH scans the computer it is installed on, reports problems with a
recommendation for each one, and offers to apply automatic fixes only after
testing them first in a temporary `niah` sandbox. If a sandbox rehearsal
fails, nothing on the real system is changed.

- Full documentation: [`NIAH.md`](NIAH.md)
- Installer and dependency details: [`INSTALL.md`](INSTALL.md)
- VM installer test harness: [`test-README.md`](test-README.md)

## Install

Windows: double-click **`install.bat`** (or run it from a terminal).

Linux / macOS / FreeBSD:

```sh
sh install.sh
```

The installer pulls NIAH from GitHub branch `niah`, checks for Python 3.7+
(required) and optional `smartmontools`, and asks permission before installing
anything.

## Portable use

Run directly from a copy of this folder:

- Windows: `niah.bat`
- Linux: `sh niah.sh`
- macOS: `sh niah.mac`

Common options: `--dry-run`, `--report report.txt`, `--apply clean-temp`,
`--no-fix`, `--temp-days N`, `--sandbox PATH`.

## Files

| File | Purpose |
| --- | --- |
| `niah.py` | Scanner, report, fix framework, sandbox rehearsal runner |
| `niah-probe.ps1` | Read-only Windows system probe |
| `niah.bat`, `niah.sh`, `niah.mac` | Platform launchers |
| `install.bat`, `install.cmd`, `install.ps1`, `install.sh`, `install.mac` | Cross-platform installer |
| `test-niah.py` | Self-tests (`python test-niah.py`) |
| `test.ps1`, `test.bat`, `test-boot.*`, `test-server.py`, `test-report-posix.py` | Hyper-V VM installer test harness |
| `debugging/` | Archived debugging scripts, reports, and findings |
| `NIAH.md`, `INSTALL.md`, `test-README.md` | Documentation |

Run self-tests:

```sh
python test-niah.py
```
