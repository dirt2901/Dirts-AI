# test - NIAH (Needle In A Haystack) installer VM test

NIAH stands for **Needle In A Haystack**.

Runs the NIAH installer inside every Hyper-V VM on this computer, one VM at a
time, using the ai-vm-framework Hyper-V conventions:

1. Stops the VM if needed and confirms it is `Off`.
2. Makes a temporary pre-test checkpoint (snapshot) on that VM.
3. Starts the VM, connects the Default Switch NIC, opens VMConnect, and waits
   for you to log in at the console.
4. Auto-types a short bootstrap command. The guest downloads the installer
   from a restricted temporary HTTP server on the host, runs the installer
   unattended, checks the installed NIAH, and uploads a result.
5. Stops the VM, restores the pre-test checkpoint, confirms `State=Off` and the
   snapshot exists.
6. Removes the temporary checkpoint (unless `-KeepSnapshot`); existing
   checkpoints such as `Resized 2026-12-20` and `Updated 2026-12-26` are never
   touched.

The next VM starts only after the previous one is restored.

## Files

| File | Purpose |
| --- | --- |
| `test.bat` | Double-click launcher; self-elevates to Administrator |
| `test.ps1` | Main Hyper-V test driver, snapshot/restore, console automation |
| `test-boot.ps1` | Windows guest bootstrap template (served to Win11) |
| `test-boot.sh` | Linux/GhostBSD guest bootstrap template (POSIX sh) |
| `test-server.py` | Restricted HTTP server: `/health`, staged files, `/result/<id>` |
| `test-report-posix.py` | Guest-side result collector/uploader for POSIX guests |

## Run

Double-click `test.bat`, or from an Administrator terminal:

```powershell
cd C:\Users\dirt\niah
.\test.bat
```

All VMs found by `Get-VM` are tested, with `Win11`, `Linux`, `GhostBSD` first
and in that order. On this machine that is exactly `Win11`, `Linux`,
`GhostBSD`.

At each VM the host console pauses and shows:

```
================ VM LOGIN PAUSE ================
Log into <VM> in the VMConnect window.
...
Press Enter to run the NIAH installer test on <VM>, or type 'abort' to stop
```

Log in through VMConnect, wait for the guest desktop, then press Enter in the
host console window. Type `abort` to stop cleanly; the current VM is still
restored from its snapshot.

If the installer needs to install a missing dependency that prompts for a
guest sudo/UAC password, type it in the VMConnect window.

## What runs in each guest

| VM | Installer command | Result collection |
| --- | --- | --- |
| Win11 | `install.bat -Yes` (with `NIAH_NO_PAUSE=1`) | `test-boot.ps1` runs installer, checks `niah.bat --version`, POSTs JSON |
| Linux | `sh install.sh --yes` | `test-boot.sh` + `test-report-posix.py`, checks `niah --version`, uploads JSON |
| GhostBSD | `sh install.sh --yes` (FreeBSD branch: `/usr/local/bin`, `pkg`) | same as Linux |

The installer itself pulls the NIAH application files from GitHub branch
`niah` inside the guest, so the guests need Default Switch internet access.
A test `pass` requires installer exit code 0, `install.json` + `niah.py`
present, and the installed launcher/app printing `niah`.

Note: guests may already have Python; if not, the installer uses the guest
package manager (`winget` on Win11, `apt` on Linux, `pkg` on GhostBSD). With
`-Yes`/`--yes` it consents automatically; Linux/GhostBSD `sudo` may still ask
for the guest password at the console.

## Options

Pass these to `test.bat` or `test.ps1`:

| Option | Meaning |
| --- | --- |
| `-VMNames Win11,Linux` | Test only the named VM(s) |
| `-SourceDir PATH` | Installer source folder (default `C:\Users\dirt\projects\niah`, or this folder if `install.ps1` is here) |
| `-WorkRoot PATH` | Work/log/results folder (default `C:\Users\dirt\niah\vm-test-run-<timestamp>`) |
| `-Port 8765` | Host HTTP server port |
| `-InstallTimeoutSec 1800` | Per-VM installer/result timeout |
| `-TypeDelayMs 15` | Console typing delay |
| `-SkipLoginPrompt` | Skip the login prompt (guest must already be logged in) |
| `-KeepSnapshot` | Keep the temporary checkpoint after restoring (for review) |
| `-DryRun` | Show the VM list, snapshot name, and plan; make no changes |

Examples:

```powershell
.\test.bat -DryRun
.\test.bat -VMNames Win11
.\test.bat -SkipLoginPrompt -InstallTimeoutSec 2400
.\test.bat -KeepSnapshot
```

## Outputs

Everything is written under `-WorkRoot`
(`C:\Users\dirt\niah\vm-test-run-<timestamp>` by default):

- `logs\niah-install-vm-test-<timestamp>.log` - host transcript log
- `logs\test-server.*.log` - HTTP server output/errors
- `results\<VM>\result.json` - guest result (status, exit code, post-check, output tail)
- `screenshots\<VM>-*.png` - VMConnect screenshots at login/terminal/result
- `summary.csv` - one row per VM
- `http\` - staged payload and `incoming\` uploads

Exit code is `0` only if every tested VM reports `pass`; otherwise `1`.

## Safety limits

- Requires Administrator for Hyper-V cmdlets, firewall rule, and VMConnect
  automation. `test.bat` requests elevation; `test.ps1` refuses a normal shell.
- Does not create or change host virtual switches; it connects guests to the
  existing `Default Switch` only when needed and logs every NIC state.
- Firewall rule `NIAH-Installer-Test-HTTP-<port>` is limited to the host
  Default Switch IP/port and Default Switch subnet; removed in `finally`.
- Stops/reverts each VM in a `finally` block even when the test fails; logs an
  error if restore itself fails.
- Existing checkpoints are listed and preserved. The temporary checkpoint is
  named `pre-niah-install-test-<timestamp>`.
- If a result upload is missing, the host times out after
  `-InstallTimeoutSec` and still stops/restores the VM.
- The temporary HTTP server is stopped and the firewall rule removed when the
  script exits.
