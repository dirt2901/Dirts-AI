# Dirts-AI — AI-Eval branch: grading and model helpers

This branch is the evaluation worktree for the Ollama benchmark effort. It
contains the shared hardened benchmark runners and model-management helpers,
plus `evaluate-results.py` for turning ungraded run folders into blind grading
packs, reviewed grades, and reports.

## Repository branches

| Branch | What it holds |
| --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Repository overview: roadmap, branch map, and how the branches fit together |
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
| `eval-skip.txt` | Run-folder substrings deferred from grading (for example gforth/compiler runs) |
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
evaluate-results.py -> eval-input.md + eval-key.csv   (blind pack)
grader              -> eval-proposals.csv + eval-template.md
evaluate-results.py --review -> eval-grades.csv       (one model at a time)
evaluate-results.py --check --report -> eval-report.md
```

Everything is written into the run folder being graded. A folder with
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

## Requirements

- Python 3.7+ (standard library only) for `evaluate-results.py` and the Python helpers.
- PowerShell 5.1+ for the Windows benchmark runner; `bash` for `.sh`/`.mac`.
- A local Ollama server (`http://127.0.0.1:11434` by default) for the model helpers.
- Run the benchmark runners from `docs/windows.md`, `docs/linux.md`, or
  `docs/macos.md`; their shared contract is in `docs/runner-unix.md` and
  `docs/safety.md`.
