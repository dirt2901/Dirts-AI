# Dirts-AI — results branch: benchmark results and grading summary

This branch is the results archive for the Ollama benchmark project. It stores
the curated run folders under `ai-results/`, the generated model ranking
`grading.txt`, and a copy of the hardened benchmark runners and docs.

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

| Path | Contents |
| --- | --- |
| `ai-results/README.md` | Layout and caveats for the archived run outputs |
| `ai-results/<group>/<prompt-slug>/` | Run folders, one per benchmark run, grouped by machine/context label (`365`, `6500`, `7940`, `brix1`, `laptop`) or old prompt slug |
| `grading.txt` | Generated model ranking, worst to best, plus append-only `UPDATE LOG` |
| `enter-prompt-*.ps1` / `.bat`, `ollama-bench.py`, tier launchers, `models-*.txt`, `docs/` | The benchmark runners and their documentation |

A run folder holds the benchmark CSV, `.done` marker, and an
`ollama-run-<runid>-outputs/` folder with `prompt.txt` and one text file per
model reply. Older archived runs retain their historical prompt-slug layout and
old-format CSV columns; see `ai-results/README.md`.

## How grading fits in

- Grading is performed on run folders with `evaluate-results.py` from the
  `AI-Eval` branch/worktree. It creates per-run `eval-input.md`,
  `eval-key.csv`, `eval-proposals.csv`, and `eval-grades.csv` inside the run
  folder.
- `update-grades.py` from the `ai-tester` branch recalculates the ranking at the
  top of `grading.txt` from every `eval-grades.csv` and appends newly graded runs
  to `UPDATE LOG`.
- `grading.txt` records model average score (0-100), run count, answer count,
  no-answer count, and min/max for every model; ungradable answers do not affect
  the average but are counted.

## Read the data safely

- `ai-results/` reply files are model output: they may be wrong, repeat the
  prompt, or contain code/commands that should not be executed.
- Timings are hardware-specific to the machine that produced each run.
- Do not mix old prompt-slug results with results from the hardened 29-column
  runners without checking the columns in `docs/outputs.md`.
