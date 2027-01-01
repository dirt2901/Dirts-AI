# Portable Ollama test scripts

This folder is a portable copy of the `tests` workflow. Copy it to another Windows, Linux or
macOS machine (any drive or folder; scripts resolve their own folder, so no paths need editing),
run tests there, and bring the new run folders back to the main machine for grading.

The `results/` folder is intentionally not copied. Each runner creates `results/` beside itself
on the machine where it runs, exactly like the main `tests` folder.

## What is in here

| Item | Purpose |
| --- | --- |
| `catalogs/tested-matrix.csv` | Snapshot of models x prompts already tested (refreshed from the main machine after grading) |
| `catalogs/prompt-texts.csv` | Exact prompt text for each active prompt label (optional override; four current prompts are also built into `make-tests.py`) |
| `omit-models.txt` | Cumulative list of below-threshold models to skip |
| `make-tests.py` + `.bat` / `.sh` / `.mac` | Builds `run-new-tests.py` from the matrix, this machine's installed models, and the omit list |
| `run-new-tests.py` + launchers | **Generated.** Runs only the missing (model, prompt) tests through the normal runner |
| `enter-prompt-models-spreadsheet-safe.ps1` | Windows benchmark runner |
| `ollama-bench.py` | Linux/macOS benchmark runner |
| `models-large.txt`, `models-small.txt`, `models-tiny.txt` | Tier model lists for the normal runner launchers |
| `pull-ollama-models.*`, `ollama-clean-models.*`, `get-ollama-models.*`, `update-model-lists.*` | Optional helpers for installing/refreshing Ollama models on another machine |
| `update-test.py`, `update-grades.py`, `remove-omits.bat`, `grading.txt` | Main-machine grading helpers, included for layout parity; grading stays on the main machine |

## Workflow on another machine

Prerequisites: Python 3.7+, Ollama running locally (`http://127.0.0.1:11434`) with the models to
test installed. Windows uses PowerShell 5.1+ for the runner.

1. Copy this folder to the machine (any location; keep the folder together).
2. Optional: install models with the pull script (it skips `omit-models.txt` entries) or `ollama pull`.
3. Regenerate the plan for **this machine's installed models**:

   Windows:
   ```powershell
   make-tests.bat --dry-run
   make-tests.bat
   run-new-tests.bat --dry-run
   ```
   Linux / macOS:
   ```bash
   ./make-tests.sh --dry-run          # or: bash make-tests.mac
   ./make-tests.sh
   ./run-new-tests.sh --dry-run       # or: bash run-new-tests.mac
   ```
   `make-tests` reads `catalogs/tested-matrix.csv`, removes `omit-models.txt` entries, skips
   base/text models without a chat template, and overwrites `run-new-tests.py` with only the
   tests that are still missing for installed models.
4. Run the plan (asks y/N first; `--yes` skips the prompt):
   ```powershell
   run-new-tests.bat
   ```

   To run the combined cycle from this folder, `test-grade.py --portable` resolves all local
   outputs (`results\`, `catalogs\`, `grading.txt`, `omit-models.txt`) from its own folder. By
   default it copies the canonical `tested-matrix.csv` and `grading.txt` from
   `Z:\ai-test-scripts` (keeping existing local copies if Z: is unreachable):
   ```powershell
   python test-grade.py --portable
   ```
   To use a different source folder/share, pass `--portable-source <folder>`; no user-profile
   paths are hardcoded.
   Outputs land in `results\` next to the scripts as `ollama-run-<runid>.csv`,
   `ollama-run-<runid>-failed.txt`, `ollama-run-<runid>.done` and
   `ollama-run-<runid>-outputs\`. Requests stream with startup (default 900s), idle (default
   180s) and total (default 3h) limits; early guardrails abort repetition loops and sustained
   output below 1 token/sec (configurable) as `error` rows, while the 3h total remains the
   safety net. Any timeout is recorded as an `error` row so the batch continues, and progress
   lines print every 30s (configurable; 0 disables).
5. Bring the new `results\ollama-run-*` files/folders back to the main machine. Move them into
   `C:\Users\dirt\projects\results\ai-results\<machine>\...` and grade them there with
   `evaluate-results.py` in `C:\Users\dirt\projects\AI-Eval`.

## Keeping the portable copy in sync

- Grading and matrix updates happen on the main machine: `evaluate-results.py` -> `update-grades`
  -> `update-test` -> `remove-omits`.
- After grading, copy the refreshed `catalogs/tested-matrix.csv` (and optionally
  `omit-models.txt`, tier lists, `grading.txt`) back into this portable folder so the next remote
  run does not repeat already-graded tests.
- `update-test.py` defaults to the local `results` folder beside it and **refuses** to overwrite
  `catalogs/tested-matrix.csv` when that folder contains no `eval-grades.csv`, protecting the
  bundled snapshot from ungraded local runs. On the main machine use the copy in
  `C:\Users\dirt\tests` (or pass `--root` to a full graded `ai-results` tree).

## Portability changes made in this copy (audit of every file, 2026-12-19)

Test workflow:
- `make-tests.py`: bundled exact prompt texts in `KNOWN_PROMPTS` plus optional
  `catalogs/prompt-texts.csv`; default `--runs-root` is `./results` when present. It no longer
  requires the results worktree to recover prompt text, so it works on another machine without
  `C:\Users\dirt\projects\results`.
- `update-test.py`: default `--root` is `./results`; refuses a tree with no graded runs rather
  than clobbering the bundled snapshot.
- `update-grades.py`: default `--root` is `./results` and default `--out` is `./grading.txt` (both
  beside the script); refuses a tree with no `eval-grades.csv`, so it can never overwrite the
  bundled `grading.txt` from ungraded local results. On the main machine it still writes the
  results worktree's `grading.txt` (pass `--root` / `--out`, as the tests-folder copy's defaults do).
- `remove-low-scoring-models.py`: the machine-specific
  `C:\Users\dirt\projects\results\grading.txt` fallback was dropped; it reads only `grading.txt`
  beside the script and `results/` folders relative to it.
- `update-test.bat`: comment no longer names a C:\ path.
- `run-new-tests.py`, `enter-prompt-models-spreadsheet-safe.ps1`, `ollama-bench.py` and their
  launchers already resolve their own folder and write to `results/` beside the scripts.

Other scripts in the folder (also copied, no changes needed - every path resolves from the script's
own folder):
- model management: `get-ollama-models.py`, `ollama-clean-models.py`, `ollama-dont-have.py`,
  `ollama-sorted.py` (read/write `catalogs/`), `pull-ollama-models.py` (fixed: its default input
  now points at `catalogs/ollama-sorted.csv` instead of the old `results/ollama-sorted.csv`),
  `update-model-lists.py`, `verify-ollama-models.py`, `remove-model-bloat.py`, `trim-models.py`,
  `get-updates.py`, `enter-prompt.py`.
- `catalogs/`, `models-*.txt`, `omit-models.txt`, `ollama-400-errors.txt`, `grading.txt`,
  `last-ollama-pull.txt`, `new-models-loaded.txt`, `models-that-dont-load.txt`: data used as-is.
- main-machine-only notes/docs left verbatim: `README.md`, `steps.txt`,
  `steps-for-a-new-project.txt` (the git worktree guide for the main machine), `totay.txt`, the two
  saved push-prompt notes. `TESTING-WORKFLOW.md` keeps its original text with a portable appendix
  added at the end.
- A backup of the previous contents of this folder is in `pre-12-19-26/`.

## What was verified (2026-12-19, from a copy at a different path)

A full copy of this folder was placed at a different path on C:
(`...\AppData\Local\Temp\opencode\other-machine\ai-test-scripts`, no results worktree, no `results/`
folder) and exercised there:

| check | result |
| --- | --- |
| every `.py` compiles | 17/17 |
| `--help` for every script | 17/17 exit 0 |
| absolute user-path references in `.py`/`.ps1`/`.bat`/`.sh`/`.mac` | 0 |
| `make-tests.py --dry-run` | works off bundled matrix (0 missing for this host's 98 non-omitted chat models) |
| `run-new-tests.py --dry-run` | prints its snapshot plan (4 groups, 413 model tests) |
| `update-test.py` with no local graded runs | refuses with guidance, exit 1, tested-matrix.csv unchanged |
| `update-grades.py` with no local graded runs | refuses with guidance, exit 1, grading.txt unchanged |
| `remove-low-scoring-models.py --dry-run --no-prune` | reads local grading.txt (435 scored, 305 below 70), exit 0, nothing removed |
| `ollama-clean-models.py` / `ollama-dont-have.py` / `ollama-sorted.py` `--dry-run` | run against bundled catalogs (dont-have saw this host's 160 installed, 0 resident) |
| `pull-ollama-models.py --dry-run` (1 GB) | selects from bundled catalogs (after the default-input fix) |
| `remove-model-bloat.py --dry-run` (7b prompt) | lists over-limit installed models, nothing removed |
| `make-tests.bat` / `.sh` / `.mac` dry runs | all run from the copied folder |
| `get-updates.py --help` and every other script's `--help` | ok (`get-updates` has no --dry-run and was not run for real here) |

Not exercised on another machine: real benchmark runs, model pulls/deletes, and grading
(`evaluate-results.py` stays in the main machine's AI-Eval worktree). The grading tools included
here are for layout parity and refuse to alter the bundled snapshot without graded local runs.
