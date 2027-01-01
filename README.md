# Dirts-AI — AI-Eval branch: grading and model helpers

This branch is the evaluation worktree for the Ollama benchmark effort. It
contains the shared hardened benchmark runners and model-management helpers,
plus `evaluate-results.py` for turning ungraded run folders into blind grading
packs, reviewed grades, and reports.

## Repository branches

| Branch | What it holds |
| --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Repository overview: branch map and how the branches fit together |
| [`AI-Eval`](https://github.com/dirt2901/Dirts-AI/tree/AI-Eval) | Grading workflow (`evaluate-results.py`) plus the shared model-management helpers |
| [`ai-tester`](https://github.com/dirt2901/Dirts-AI/tree/ai-tester) | Full test toolbox: model updates, verification, test planning, grading updates, omit pruning, portable bundle |
| [`ai-vm-framework`](https://github.com/dirt2901/Dirts-AI/tree/ai-vm-framework) | Hypervisor comparison guides and per-hypervisor VM setup guides |
| [`finder`](https://github.com/dirt2901/Dirts-AI/tree/finder) | Draft implementation plan for the Finder local file-index/search tool (planning only) |
| [`results`](https://github.com/dirt2901/Dirts-AI/tree/results) | `ai-results/` benchmark output archive and `grading.txt` model ranking |

## What is on this branch

| File group | Purpose |
| --- | --- |
| `evaluate-results.py` + `.bat` / `.sh` / `.mac` | Pick an ungraded run, prepare a blind pack, review grades, validate, and generate a report |
| `docs/evaluate-results.md` | Full grading guide: run folder layout, commands, files written, grading scale, exit codes |
| `eval-skip.txt` | Optional run-folder substrings to leave out of text grading; execution-required tests go to `grade-vm-testing` instead |
| `grade-vm-testing.ps1` / `.bat` + `grade-vm-testing.README.md` | VM execution testing workflow for tests that must compile/generate/translate/run programs off the host; snapshots, VMConnect login pauses, HTTP bootstrap, result polling, 75/50 smoke grades, workflow refresh |
| `step-1.bat` ... `step-5.bat`, `step-3-server.py`, `step-5-build.ps1`, `test-vm-grading.*`, `verify-steps-1-5.*`, `cleanup-step6.*` | VM test setup, debug, verification, and cleanup helpers; plan in `2026-12-26-gforth-compiler-vm-test-plan.md` |
| `install-ai-eval.ps1` / `.bat` | Dependency checker/installer for this workflow; asks permission before any installation and publishes the portable copy to `Z:\AI-Eval` (`-CheckOnly`, `-PortableOnly`, `-NoPortableCopy`) |
| `enter-prompt-*.ps1` / `.bat`, `ollama-bench.py`, tier launchers | The hardened benchmark runners (`docs/README.md` explains every runner file) |
| `get-ollama-models`, `ollama-clean-models`, `ollama-dont-have`, `ollama-sorted`, `pull-ollama-models`, `update-model-lists`, `verify-ollama-models`, `remove-model-bloat`, `trim-models`, `get-updates` | Model catalog, pull, verify, prune, and monthly update helpers (each with platform launchers) |
| `docs/` | Runner documentation plus `evaluate-results.md` |

The tier list files (`models-tiny.txt`, `models-small.txt`, `models-large.txt`)
are not tracked on this branch; pass `--list-file` or `-ListFile` with your own
list when running the benchmark launchers.

## Grading workflow

`evaluate-results.py` does **not** judge answers; the grader reads the prepared
pack and writes proposals, then you accept or override scores.

```text
Chief / grading templates -> one canonical eval-template.md per prompt (refreshed monthly)
evaluate-results.py       -> eval-template.md snapshot + eval-input.md + eval-key.csv
grader                    -> eval-proposals.csv (reads the snapshot; must not modify it)
evaluate-results.py --review -> eval-grades.csv       (one model at a time)
evaluate-results.py --check --report -> eval-report.md
```

The canonical templates live in Chief at
`chief\grading\templates\<prompt-key>\`. The grader reads the run-folder snapshot
rather than creating or changing a reference answer. Everything is written into
the run folder being graded. A folder with
`eval-grades.csv` counts as tested and is no longer offered. Use `--status` to
see progress, `--watch` to print a liveness heartbeat during long passes, and
`--dry-run` to preview changes.

### Quick start

```sh
# list runs that still need grading
python3 evaluate-results.py

# prepare run number 3 from the list
python3 evaluate-results.py 3

# grade the pack, then review the proposals one model at a time
python3 evaluate-results.py --run "<run folder>" --review

# validate and write the report
python3 evaluate-results.py --run "<run folder>" --check --report
```

Windows launchers are `evaluate-results.bat`; Linux/macOS use `.sh` or `.mac`.
See [`docs/evaluate-results.md`](docs/evaluate-results.md) for the full command
list, file formats, grading scale, deferred runs, and exit codes.

## Execution-required tests (`grade-vm-testing`)

Any benchmark test that requires **compiling, code generation, programming-language
translation, or any other requirement for running programs that are not allowed to
run on the host** must use the VM execution testing workflow (`grade-vm-testing`),
not host execution and not deferred text grading via `eval-skip.txt`.

- **Windows 11 host:** run `grade-vm-testing.bat` (or
  `powershell -NoProfile -ExecutionPolicy Bypass -File grade-vm-testing.ps1 -Mode Run`).
  It discovers the Default Switch host IP, starts the restricted `step-3-server.py`
  HTTP endpoint, snapshots and boots the `Win11`, `Linux` and `GhostBSD` Hyper-V
  VMs, pauses for VMConnect login, injects only the short Step-4 bootstrap command
  (`boot.ps1` / `boot.sh`), polls each per-test upload, saves results, reverts
  snapshots, and replaces deferred grades (pass = 75 / partial, fail = 50 /
  incorrect). VM tests have a per-VM timeout (`-VmRunTimeoutSec`, default 7200 s).
- **Linux and macOS hosts:** do not compile, code-generate, translate, or run
  generated programs on the host. The portable benchmark scripts remain for
  allowed ordinary prompt runs; route execution-required tests to the Windows 11
  `grade-vm-testing` workflow. The current Hyper-V guest set is Windows 11, Linux
  and GhostBSD; Hyper-V cannot host macOS guests.
- See [`grade-vm-testing.README.md`](grade-vm-testing.README.md) for the full VM
  workflow, debug/verification helpers, and cleanup steps.

## Requirements

- Python 3.7+ (standard library only) for `evaluate-results.py` and the Python helpers.
- PowerShell 5.1+ for the Windows benchmark runner; `bash` for `.sh`/`.mac`.
- A local Ollama server (`http://127.0.0.1:11434` by default) for the model helpers.
- Run the benchmark runners from `docs/windows.md`, `docs/linux.md`, or
  `docs/macos.md`; their shared contract is in `docs/runner-unix.md` and
  `docs/safety.md`.

## Installer and portable copy

Run **`install-ai-eval.bat`** on Windows 11 (it self-elevates) to check all
dependencies and publish/refresh the portable copy at `Z:\AI-Eval`. It checks
Windows 11/PowerShell 5.1+, Python 3.7+, the Hyper-V feature and module, the
`Win11`/`Linux`/`GhostBSD` VMs, the Default Switch, `tar.exe`, and optional
Git/Ollama. It **asks permission before any installation** and never installs
silently.

The portable copy at `Z:\AI-Eval` is a **small payload** by default: only
`install-ai-eval.ps1`, `install-ai-eval.bat`, and `PORTABLE-MANIFEST.txt`.
When run, the installer pulls any missing workflow files from GitHub
(`https://github.com/dirt2901/Dirts-AI`, branch `AI-Eval`) into its own folder
before checking dependencies. Use `-PullLatest` to refresh existing files,
`-FetchOnly` to just download, `-NoGitHubFetch` to stay offline, and
`-FullPortable` to publish all workflow files into `Z:\AI-Eval` instead. Other
switches: `-CheckOnly` (report only), `-PortableOnly` (copy only),
`-NoPortableCopy`, `-RepoUrl`, `-Branch`.
