# Installing ai-tester

The installer downloads the **ai-tester** branch of
[Dirts-AI](https://github.com/dirt2901/Dirts-AI) from GitHub and installs it
into a folder of your choice. It works on Windows, Linux, and macOS, asks
permission before installing any dependency or replacing files in a non-empty
folder, and needs no Git installation.

## Requirements

| Component | Why | Installer behavior |
| --- | --- | --- |
| Windows PowerShell 5.1+ | Windows benchmark runner (`enter-prompt-models-spreadsheet-safe.ps1`) | Built into Windows 10/11; the installer stops with a message if unavailable |
| Python 3.7+ | Runs `ollama-bench.py` and all `.py` tools (standard library only, no pip packages) | Detects Python; if missing, asks permission before installing it with `winget` (Windows) or the available package manager / Homebrew (Linux/macOS) |
| Ollama | Runs the local models that ai-tester tests | Detects the CLI/server; if missing, asks permission before installing it (`winget` on Windows, Homebrew on macOS, official install script on Linux). You may skip this and install Ollama later |
| Bash | Linux/macOS launchers and `install.sh` | Built into Linux/macOS |
| Git | Not required by the installer | The installer downloads the branch archive directly from GitHub |

## Windows

Double-click `install.bat` (or `install.cmd`), or run from PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

Choose a folder or pass one directly:

```powershell
.\install.ps1 -InstallDir "C:\Tools\ai-tester"
```

The installer:

1. Checks Python 3.7+. If missing, it asks **“Install Python 3.12 with winget now? [y/N]”** and only runs `winget` after you answer `y`.
2. Checks Ollama. If missing, it asks permission before installing it with `winget`. If Ollama is installed but not running, it prints a warning and continues.
3. Asks for the install folder (default `%USERPROFILE%\ai-tester`). If the folder exists and is not empty, it asks before replacing same-name files; other files are kept.
4. Asks **“Download … branch 'ai-tester' from GitHub and install into … now? [Y/n]”** before downloading.
5. Downloads `https://github.com/dirt2901/Dirts-AI/archive/refs/heads/ai-tester.zip`, extracts it safely, copies it into the folder, and verifies `ollama-bench.py --help`.

## Linux and macOS

```bash
bash install.sh
```

Or choose the folder directly:

```bash
bash install.sh --dir "$HOME/ai-tester"
```

The installer:

1. Checks `python3` / `python` for 3.7+. If missing, it asks permission before installing Python with `apt-get`, `dnf`, `yum`, `pacman`, `zypper`, or `apk` on Linux, or Homebrew on macOS. It never pipes a remote script into a shell.
2. Checks Ollama. If missing, it asks permission before installing it: Homebrew formula (`brew install ollama`) on macOS; on Linux it downloads `https://ollama.com/install.sh` to a temp file, asks separately before running it, then deletes the temp file.
3. Asks for the install folder (default `$HOME/ai-tester`). If the folder exists and is not empty, it asks before replacing same-name files; other files are kept.
4. Asks before downloading the branch archive from GitHub.
5. Downloads and extracts `https://github.com/dirt2901/Dirts-AI/archive/refs/heads/ai-tester.tar.gz`, copies the files, and verifies `ollama-bench.py --help`.

## Options

| Windows (`install.ps1`) | Linux/macOS (`install.sh`) | Meaning |
| --- | --- | --- |
| `-InstallDir <folder>` | `--dir <folder>` | Destination folder |
| `-Branch <name>` | `--branch <name>` | Branch to install (default `ai-tester`) |
| `-Repo <url>` | `--repo <url>` | Repository URL (default `https://github.com/dirt2901/Dirts-AI`) |
| `-Help` | `--help` | Show usage |

## After installation

```powershell
cd $HOME\ai-tester
```

```bash
cd "$HOME/ai-tester"
```

- Read `README.md` and `README-PORTABLE.md`.
- Windows benchmark launchers: `enter-prompt-models-spreadsheet-safe.bat` or `enter-prompt.bat`.
- Linux: `./enter-prompt-tiny-models-spreadsheet-unload.sh` (or `bash ...`).
- macOS: `bash enter-prompt-tiny-models-spreadsheet-unload.mac`.
- Make sure Ollama is running (`ollama list`) before running tests; pull models with `pull-ollama-models` or `ollama pull <model>`.

## Updating

Re-run the installer and point it at the same folder. When prompted that the
folder is not empty, answer `y` to update same-name files from the latest
`ai-tester` branch; other files such as `results/` are kept.

## Portable copy

A ready-to-use portable copy lives in `Z:\ai-tester` (the installer scripts,
all scripts, catalogs, and docs with no `results/` folder). On another machine
you can run `install.bat` / `install.ps1` (Windows) or `bash install.sh`
(Linux/macOS) from that folder to install the current `ai-tester` branch from
GitHub, or run the scripts directly from the portable folder.
