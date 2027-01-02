# finder-test

Hyper-V VM test that **installs Finder and verifies that it runs** in the
ai-vm-framework VMs. It follows the same snapshot/network/VMConnect login/HTTP
bootstrap/restore process as `installer-test`:

1. Verifies the selected VMs (`Win11`, `Linux`, `GhostBSD`) are `Off`.
2. Creates a pre-test Hyper-V checkpoint (snapshot) on each VM and verifies it.
3. Attaches the `Default Switch` network adapter, starts the VM, opens
   `VMConnect`, and **pauses for the owner to log into the guest**.
4. Serves the local `finder.py` payload plus `install.ps1` / `install.sh` and
   per-VM bootstrap scripts from a temporary restricted HTTP endpoint on the
   Default Switch network.
5. After the owner presses Enter, types the short bootstrap command into the
   guest terminal. The guest then:
   - downloads and runs the installer into the normal default Finder folder
     with the default-yes prerequisite flag;
   - downloads the served `finder.py` and `test_finder_features.py` payloads into
     the install folder and verifies the launcher/payload presence;
   - runs **`finder --version`**, **`finder doctor`**, **`finder --help`**,
     and **`finder smoke-test`** through the installed launcher
     (`finder.cmd` on Windows, `finder.sh` / `finder.bsd` / `finder.mac` on
     POSIX);
   - runs all 8 tests in `test_finder_features.py` with `python -m unittest -v`
     from the install folder, capturing the complete unittest log;
   - uploads installer exit code, marker details, `finder.py` presence, command
     exit codes, unittest exit code/counts/log, first output lines, and
     timestamps.
6. Records outcome JSON, summary CSV/JSON, log, and VMConnect screenshots under
   `finder-test-results\<timestamp>\`.
7. Stops the VM, restores the pre-test checkpoint, verifies `State=Off` and the
   snapshot exists, and closes the VMConnect window it opened.

A VM passes only when all of these are true:

- installer exit code is `0`;
- `install.json` exists with `product: "Finder"`;
- `finder.py` exists in the install folder;
- `--version`, `doctor`, `--help`, and `smoke-test` each exit `0` through the
  installed launcher;
- all 8 tests in `test_finder_features.py` pass (`Ran 8 tests` / `OK`, exit 0,
  no failures/errors/skips).

The complete unittest output for each VM is saved as
`outcomes\<VM>-unittest.log` beside the per-VM `outcome.json`. Finder is
restored to the pre-test snapshot regardless of pass/fail.

`finder.py` is currently a smoke-test scaffold implementing `--version`,
`--help`, `doctor`, and `smoke-test`; `finder-test` serves this local file as
part of its payload so the test works even before the file is pushed to GitHub.

## Run

Double-click `finder-test.bat` (self-elevates), or from elevated PowerShell:

```powershell
.\finder-test.ps1 -Mode Run
```

At each login pause:

- Log into the guest through VMConnect and confirm desktop/network readiness.
- Press **Enter** in the script window to install and run Finder.
- Type `skip` to skip the current VM, or `abort` to stop the run.

## Safe checks

```powershell
.\finder-test.ps1 -Mode DryRun     # validate files and print the plan
.\finder-test.ps1 -Mode SelfTest   # test HTTP server, bootstrap scripts, report parser
```

`DryRun` and `SelfTest` do not touch Hyper-V, VMs, snapshots, firewall rules, or
the results folder.

## Options

- `-VMNames Win11,Linux,GhostBSD` — order/subset of built-in VMs.
- `-SnapshotPrefix pre-finder-test` — checkpoint name prefix; default includes
  the run timestamp.
- `-SnapshotName NAME` — explicit checkpoint name.
- `-WorkRoot DIR` — results root (default `finder-test-results`).
- `-Port 8767` — temporary HTTP bootstrap port.
- `-ResultTimeoutSec 1800` — per-VM wait for installer + Finder checks.
- `-SkipLoginPrompt` — unattended/repeat runs only (guest already logged in).
- `-DeleteSnapshotAfterRestore` — remove the temporary checkpoint after a
  verified restore. Default keeps it for owner review.

## Requirements

- Windows host with Hyper-V and the built-in `Win11`, `Linux`, `GhostBSD` VMs.
- VMs `Off` before the run.
- Elevated PowerShell (or `finder-test.bat`, which requests elevation).
- Host Python 3.7+ for the embedded HTTP result server.
- Working Default Switch networking/login in each guest.
- `finder.py` and `test_finder_features.py` present beside `finder-test.ps1`;
  the test serves them in the HTTP payload and copies them into the install
  folder after the installer runs. (Mac is not a Hyper-V guest; `install.mac`
  and `finder.mac` wrap the shared POSIX scripts.)
