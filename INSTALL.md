# Installing NIAH (Needle In A Haystack)

NIAH stands for **Needle In A Haystack**.

NIAH installs with a small native installer for each OS. The installer:

1. Pulls the NIAH files from the GitHub branch **`niah`**
   (`https://raw.githubusercontent.com/dirt2901/Dirts-AI/niah/...`).
2. Checks for required and optional dependencies.
3. **Asks for permission before installing any missing program.**
4. Copies NIAH into a per-user install folder.
5. Runs a smoke test (`niah.py --version`).
6. Offers to add a `niah` command to PATH or `~/.local/bin` (also asks first).

## Quick start

Run the installer from a checkout of the `niah` branch, or copy the installer
files to the target computer and run them there. The installer fetches the
NIAH application files from GitHub itself.

**Windows (PowerShell 5.1+):**

Double-click **`install.bat`** — no options or command line needed. It runs the
installer and keeps the window open at the end so the result is readable.

Or from a Command Prompt:

```bat
install.bat
```

`install.cmd` is kept as an alternate launcher without the end-of-run pause, or run PowerShell directly:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

**Linux:**

```bash
bash install.sh
```

**macOS:**

```bash
bash install.mac
```

**FreeBSD / GhostBSD:**

```sh
sh install.sh
```

The installed default folders are:

| OS | Install folder | Optional command |
| --- | --- | --- |
| Windows | `%LOCALAPPDATA%\Programs\niah` | add that folder to the user PATH so `niah` runs `niah.bat` |
| Linux | `~/.local/share/niah` (`$XDG_DATA_HOME/niah` if set) | `~/.local/bin/niah` |
| macOS | `~/Library/Application Support/niah` | `~/.local/bin/niah` |
| FreeBSD / GhostBSD | `~/.local/share/niah` | `~/.local/bin/niah` |

## Dependencies

| Dependency | Required? | Used for | If missing |
| --- | --- | --- | --- |
| **Python 3.7+** | Yes | Runs `niah.py` | Installer asks permission, then installs via `winget`/`choco`/`scoop` (Windows), the detected Linux package manager (`apt-get`, `dnf`, `yum`, `pacman`, `zypper`, `apk`), `pkg` on FreeBSD/GhostBSD, or Homebrew on macOS. If no supported package manager exists, it prints exact manual instructions. |
| `smartctl` (`smartmontools`) | Optional | Disk SMART health check on Linux/macOS/Windows | Installer reports the check will be skipped and asks permission to install it via the same package manager/Homebrew. Failure to install is not fatal. |
| PowerShell 5.1+ | Built in on Windows | Windows system probe (`niah-probe.ps1`) and installer | No download; Windows 10/11 include it. |
| `systemctl`, `journalctl`, `timedatectl`, `resolvectl`/`systemd-resolve` | Built in with systemd on Linux | Failed units, error journal, NTP sync, DNS cache flush | Optional; missing tools are skipped and the scan continues. |
| `df`, `sysctl`, `diskutil`, `vm_stat`, `dscacheutil`, `killall` | Built in on macOS | Volumes, memory, disk health, crash reports, DNS cache flush | Built in. |

No program is installed without a `y` answer at the prompt (or an explicit
`-Yes`/`--yes` on the command line). Declining a required dependency stops the
install cleanly with instructions.

## Installer options

### Windows (`install.ps1` / `install.bat` / `install.cmd`)

| Option | Meaning |
| --- | --- |
| `-Dir DIR` | Install folder (default: `%LOCALAPPDATA%\Programs\niah`) |
| `-Src DIR` | Use a local NIAH folder instead of downloading from GitHub |
| `-Yes` | Answer yes to all prompts (dependency installs and PATH) |
| `-NoDeps` | Do not offer to install missing dependencies |
| `-NoPath` | Do not offer to add the install folder to the user PATH |

`install.bat` forwards any of these options, or just double-click it for the
default interactive install. Set `NIAH_NO_PAUSE=1` to skip its final
"Press any key" when calling it from automation.

Example without prompts that touches no system settings:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -Dir C:\Tools\niah -NoDeps -NoPath
```

### Linux / macOS / FreeBSD (`install.sh`, `install.mac`)

| Option | Meaning |
| --- | --- |
| `--dir PATH` | Install folder |
| `--src PATH` | Use a local NIAH folder instead of downloading from GitHub |
| `--yes` | Answer yes to all prompts |
| `--no-deps` | Do not offer to install missing dependencies |
| `--no-path` | Do not offer to create `~/.local/bin/niah` |

Examples:

```bash
bash install.sh --dir "$HOME/.local/share/niah" --no-deps --no-path
bash install.sh --src /path/to/repo --no-deps --no-path
```

## Files installed

The installer copies these files into the install folder:

`niah.py`, `niah-probe.ps1`, `niah.bat`, `niah.sh`, `niah.mac`,
`test-niah.py`, `NIAH.md`, plus `install.json` (source, branch, timestamp).

It does not copy the debugging archive or the Ollama benchmark toolbox from
the branch; those stay in the repository.

## Download source

The installer downloads each file from:

```
https://raw.githubusercontent.com/dirt2901/Dirts-AI/niah/<file>
```

No archive extraction is needed. If a file download fails or is empty, the
installer stops and does not run the smoke test. On Windows it uses the
built-in `Invoke-WebRequest`; on Linux/macOS it uses `curl`, `wget`, or
Python's `urllib.request`.

For a fork or mirror, set the raw URL base before running the shell installer:

```bash
NIAH_REPO_RAW="https://raw.githubusercontent.com/<user>/<repo>/niah" bash install.sh
```

## After installing

Run NIAH with:

- Windows: `%LOCALAPPDATA%\Programs\niah\niah.bat` (or `niah` after adding to PATH)
- Linux: `~/.local/share/niah/niah.sh` (or `niah`)
- macOS: `bash "$HOME/Library/Application Support/niah/niah.mac"` (or `niah`)

Every automatic fix is still tested in a temporary `niah` sandbox before
anything is changed. See `NIAH.md` for scan details.

## Uninstalling

Delete the install folder. If you added the command/launcher, also remove
`~/.local/bin/niah` (Linux/macOS) or the install folder entry from the user
PATH (Windows). NIAH does not create a background service or scheduled task.
