# Linux files

Three `.sh` launchers plus the shared runner `ollama-bench.py`
(see [runner-unix.md](runner-unix.md)).

Requirements: `bash` and Python 3.7 or later. Nothing from pip, no `jq`, no
`curl` — the runner uses only the Python standard library.

## 1. `enter-prompt-tiny-models-spreadsheet-unload.sh`

Runs the **tiny** tier: 38 list entries, models under 9B.

Step by step, what the file does:

1. `#!/usr/bin/env bash` — run under bash when executed directly.
2. `set -u` — fail on an unset variable rather than silently expanding to nothing.
3. `here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)` — the directory this file
   lives in, resolved absolutely. `CDPATH=` stops a user's `CDPATH` from changing
   where `cd` lands; `--` stops a directory name starting with `-` being read as
   an option.
4. `cd "$here"` — work next to the scripts, so relative paths mean the same thing
   no matter where you launched from.
5. Check `ollama-bench.py` exists; if not, print `Missing script: …` and exit 1.
6. Check `models-tiny.txt` exists; if not, print `Missing model list: …` and exit 1.
7. Find an interpreter: try `python3`, then `python`, and for each one actually run
   `import sys; raise SystemExit(0 if sys.version_info.major == 3 else 1)`. A
   `python` that is Python 2 is rejected instead of being used.
8. If neither works: print `Python 3 not found on PATH…` and exit 1.
9. `"$python" ollama-bench.py --list-file models-tiny.txt` — start the runner with
   **only** the list file. No prompt and no user text is put on a command line,
   and the runner asks for the prompt itself.
10. `code=$?` — keep the runner's exit code.
11. Print `Finished.` or `Exit code: N`, then `exit "$code"` so a caller (cron, CI,
    another script) sees the real result.

What it deliberately does **not** do: accept or forward arguments. `$@` is never
used, so nothing you type after the file name can reach a shell.

Run it:

```bash
bash enter-prompt-tiny-models-spreadsheet-unload.sh
```

or, once:

```bash
chmod +x enter-prompt-*-models-spreadsheet-unload.sh
./enter-prompt-tiny-models-spreadsheet-unload.sh
```

`bash file.sh` needs no executable bit; `./file.sh` does. The repository marks
these files executable, so a fresh clone can run them directly.

For a scripted run, call the runner:

```bash
python3 ollama-bench.py --list-file models-tiny.txt --prompt "Say ok" --yes
```

## 2. `enter-prompt-small-models-spreadsheet-unload.sh`

Identical except for steps 6 and 9: `models-small.txt` (46 entries — the tiny list
plus the 12B–16B additions).

## 3. `enter-prompt-large-models-spreadsheet-unload.sh`

Identical except for the list: `models-large.txt` (96 entries). Expect hours on a
CPU-only machine. Rows are written as the run proceeds, so an interrupted run
still leaves a usable CSV; `.done` records how far it got and why it stopped.

## Line endings

These files must stay LF. A CRLF shell script fails with
`bad interpreter: /usr/bin/env bash^M`. The repository's `.gitattributes` pins
`*.sh text eol=lf`, so a clone on Windows still checks out LF.

If you ever edit them on Windows, keep the editor in LF mode.

## Running unattended

The launchers ask for a prompt on stdin, so for a non-interactive run pass the
prompt to the runner instead:

```bash
python3 ollama-bench.py --list-file models-tiny.txt --prompt "Say ok" --yes
echo $?   # 0 only if every model ran, every row was written, every unload verified
```

## Execution-required tests

Tests that require compiling, code generation, programming-language translation,
or any other requirement for running programs that are not allowed to run on the
host must not run on Linux either. Use the portable benchmark scripts only for
allowed prompt runs and route execution-required tests to the Windows 11
`grade-vm-testing` workflow (Hyper-V guests: Windows 11, Linux, GhostBSD; no macOS
Hyper-V guest). See [`../grade-vm-testing.README.md`](../grade-vm-testing.README.md).
