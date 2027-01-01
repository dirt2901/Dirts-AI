# installer-test

Hyper-V VM test for the Finder installers. It follows the ai-vm-framework
Hyper-V workflow and the process used by `grade-vm-testing`:

1. Verifies the selected VMs (`Win11`, `Linux`, `GhostBSD`) exist and are `Off`.
2. Creates a pre-test Hyper-V checkpoint (snapshot) on each VM and verifies it.
3. Attaches the `Default Switch` network adapter, starts the VM, opens
   `VMConnect`, and **pauses for the owner to log into the guest**.
4. Serves the local `install.ps1` / `install.sh` (and the other installer files)
   from a temporary restricted HTTP endpoint on the Default Switch network.
5. After the owner presses Enter, types a short bootstrap command into the guest
   terminal. The guest downloads and runs its installer into its normal default
   folder, then uploads the outcome (exit code, `install.json` presence/product,
   Python/Fossil versions, file count) back to the host.
6. Records the outcome JSON, summary CSV/JSON, log, and VMConnect screenshots
   under `installer-test-results\<timestamp>\`.
7. Stops the VM, restores the pre-test checkpoint, verifies `State=Off` and the
   snapshot exists, and closes the VMConnect window it opened.

Mac is not a Hyper-V guest (Hyper-V cannot host macOS), so the built-in VM test
covers Windows 11, Linux, and GhostBSD. `install.mac` is a thin wrapper around
`install.sh`.

## Run

Double-click `installer-test.bat` (it self-elevates), or from an elevated
PowerShell:

```powershell
.\installer-test.ps1 -Mode Run
```

At each login pause:

- Log into the guest through the VMConnect window and confirm the desktop and
  network are ready.
- Press **Enter** in the script window to load and run the installer.
- Type `skip` to skip the current VM, or `abort` to stop the run.

If the installer needs a `sudo` password on Linux/GhostBSD, answer it in the
guest terminal; the installer runs interactively for that prompt.

## Safe checks

```powershell
.\installer-test.ps1 -Mode DryRun     # validate files and print the plan
.\installer-test.ps1 -Mode SelfTest   # test HTTP server, bootstrap scripts, report parser
```

`DryRun` and `SelfTest` do not touch Hyper-V, VMs, snapshots, firewall rules, or
the results folder.

## Options

- `-VMNames Win11,Linux,GhostBSD` — order/subset of built-in VMs.
- `-SnapshotPrefix pre-installer-test` — checkpoint name prefix; default name
  includes the run timestamp.
- `-SnapshotName NAME` — explicit checkpoint name (all VMs in the run use it).
- `-WorkRoot DIR` — results root (default `installer-test-results` beside the
  script).
- `-Port 8766` — temporary HTTP bootstrap port.
- `-ResultTimeoutSec 1800` — per-VM wait for the guest installer result.
- `-SkipLoginPrompt` — unattended/repeat runs only (guest must already be
  logged in at the desktop).
- `-DeleteSnapshotAfterRestore` — remove the temporary pre-test checkpoint after
  a verified restore. Default keeps it for owner review.

Snapshots are created before network attachment, so restoring returns the VM to
its pre-test state (including networking).

## Requirements

- Windows host with Hyper-V and the built-in `Win11`, `Linux`, `GhostBSD` VMs.
- VMs `Off` before the run.
- Elevated PowerShell (or `installer-test.bat`, which requests elevation).
- Host Python 3.7+ for the embedded HTTP result server.
- Working Default Switch networking/login in each guest.
- Guest prerequisites (`Python`, `Fossil`) are handled by the installer under
  test; the installers are run with their default-yes flags, and the VM is
  restored afterward regardless of outcome.
