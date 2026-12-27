# macOS files

Three `.mac` launchers plus the shared runner `ollama-bench.py`
(see [runner-unix.md](runner-unix.md)).

Requirements: `bash` (ships with macOS) and Python 3.7 or later. `python3` comes
from Xcode Command Line Tools (`xcode-select --install`), Homebrew
(`brew install python`) or python.org. No third-party packages are used.

## About the `.mac` extension

`.mac` is a label, not a file type macOS recognises. These files are ordinary bash
scripts — the same content as the `.sh` launchers, with a macOS header. Two
consequences:

- **Finder will not run them.** Double-clicking opens an editor. Use a terminal.
- **Run them with bash**, which needs no executable bit:

```bash
bash enter-prompt-tiny-models-spreadsheet-unload.mac
```

Or mark them executable once and run them directly:

```bash
chmod +x enter-prompt-*-models-spreadsheet-unload.mac
./enter-prompt-tiny-models-spreadsheet-unload.mac
```

The shebang is `#!/usr/bin/env bash`, so `./file.mac` works exactly like
`./file.sh` once the executable bit is set. macOS ships bash 3.2; these scripts
use nothing newer.

If you download the repository as a ZIP, macOS may add a quarantine attribute.
For shell scripts run from a terminal this does not block execution; if you ever
see a Gatekeeper warning about a downloaded file, remove the attribute for the
folder you trust:

```bash
xattr -dr com.apple.quarantine .
```

## 1. `enter-prompt-tiny-models-spreadsheet-unload.mac`

Runs the **tiny** tier: 38 list entries, models under 9B.

Step by step:

1. `#!/usr/bin/env bash` — bash when executed directly.
2. `set -u` — fail on unset variables.
3. `here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)` — this file's directory,
   absolute, immune to `CDPATH` and to names beginning with `-`.
4. `cd "$here"` — run next to the scripts.
5. Check `ollama-bench.py` exists, else `Missing script: …`, exit 1.
6. Check `models-tiny.txt` exists, else `Missing model list: …`, exit 1.
7. Find Python: try `python3`, then `python`, verifying `sys.version_info.major == 3`
   by running it. On macOS `python` is often absent or Python 2; the probe rejects
   it rather than failing later with a syntax error.
8. If neither works: `Python 3 not found on PATH…`, exit 1.
9. `"$python" ollama-bench.py --list-file models-tiny.txt` — the runner gets only
   the list file and asks for the prompt itself.
10. Keep the exit code, print `Finished.` or `Exit code: N`, exit with that code.

Arguments are deliberately not accepted or forwarded.

## 2. `enter-prompt-small-models-spreadsheet-unload.mac`

Same steps, list `models-small.txt` (46 entries).

## 3. `enter-prompt-large-models-spreadsheet-unload.mac`

Same steps, list `models-large.txt` (96 entries).

## Apple Silicon notes

- Ollama on Apple Silicon uses Metal, so `/api/ps` reports a VRAM share and the
  `processor` column can read `100% GPU`. The runner records whatever the server
  reports; it does not assume a GPU.
- Keep the machine on power and awake for a long list. `caffeinate -i` in front of
  a run prevents idle sleep:

```bash
caffeinate -i bash enter-prompt-large-models-spreadsheet-unload.mac
```

- Timings are hardware-specific. Compare rows from the same machine, prompt,
  context length and endpoint only.

## Line endings

`.mac` files must stay LF, like `.sh`. `.gitattributes` pins `*.mac text eol=lf`.

## Execution-required tests

Tests that require compiling, code generation, programming-language translation,
or any other requirement for running programs that are not allowed to run on the
host must not run on macOS either. Use the portable benchmark scripts only for
allowed prompt runs and route execution-required tests to the Windows 11
`grade-vm-testing` workflow (Hyper-V guests: Windows 11, Linux, GhostBSD; macOS
guests are not supported on Hyper-V). See
[`../grade-vm-testing.README.md`](../grade-vm-testing.README.md).
