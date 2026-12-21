# Dirts-AI

Dirts-AI is a local workspace for running and grading Ollama models. It holds
hardened cross-platform benchmark runners, the model catalog and update tools,
test-planning and grading helpers, an archive of benchmark results, VM setup
guides, and the implementation plan for a local file-index/search tool called
Finder.

Each branch has its own README with the details for that branch. This page is
the repository overview and roadmap.

## Roadmap

### Done

- Hardened Windows/Linux/macOS Ollama benchmark runners with verified CSV rows,
  unload checks, prompt privacy, a 3-hour request cap, safe results-folder
  handling, and mirrored exit codes.
- Model catalog, pull, verify, and update chain: `get-updates.py`,
  `get-ollama-models.py`, `ollama-clean-models.py`, `ollama-dont-have.py`,
  `ollama-sorted.py`, `pull-ollama-models.py`, `verify-ollama-models.py`, and
  `update-model-lists.py` (which appends loaded models and prunes tier lists to
  the models installed in Ollama).
- Test planning and grading updates: `update-test.py`, `make-tests.py`,
  `run-new-tests.py`, `update-grades.py`, `remove-low-scoring-models.py`, and
  the portable-copy workflow (`README-PORTABLE.md`).
- Blind grading workflow in `AI-Eval`: `evaluate-results.py`, resumable
  `--review`, `--status`/`--watch`, `--check`, and `--report`.
- Results archive under `ai-results/` with the generated `grading.txt` model
  ranking and append-only `UPDATE LOG`.
- Hypervisor comparison notes for Windows, Linux, and macOS hosts, plus
  per-hypervisor setup guides and Hyper-V guest notes.
- Repository delivery controls: signed commits with the numeric-ID noreply
  identity, protected branches requiring signed commits, a global pre-commit
  identity/policy hook, a user-level agent guard hook, and the bare-`@name`
  agent instruction.

### Next

- Continue grading new benchmark runs and refresh `grading.txt`.
- Review and approve the Finder plan (`PLAN.md` on the `finder` branch), then
  start the implementation phases described there: foundation and data layer,
  folder scanning and change detection, duplicate and archive inspection, the
  web page, interactive mode, installer, and cross-platform hardening.
- Keep the branch READMEs, branch map, and data files in sync as work lands.

### Longer term

- Finder v1 as specified in the `finder` branch's `PLAN.md`: a Python standard-library tool backed by
  one Fossil repository, with search, change checks, duplicate analysis, empty
  and archive highlighting, and an offline loopback-only web page.
- Broader benchmark coverage and grading as new models and prompts are added.

## Branch map

| Branch | Role | Details |
| --- | --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Repository landing page: overview, roadmap, branch map, and how the pieces fit together | This README |
| [`ai-tester`](https://github.com/dirt2901/Dirts-AI/tree/ai-tester) | Full test and benchmark toolbox: hardened runners, model updates, list pruning, test planning, grading updates, omit pruning, catalogs, portable workflow | [`ai-tester` README](https://github.com/dirt2901/Dirts-AI/blob/ai-tester/README.md), `TESTING-WORKFLOW.md`, `README-PORTABLE.md` |
| [`AI-Eval`](https://github.com/dirt2901/Dirts-AI/tree/AI-Eval) | Blind grading and reporting, plus the shared model-management helpers | [`AI-Eval` README](https://github.com/dirt2901/Dirts-AI/blob/AI-Eval/README.md), `docs/evaluate-results.md` |
| [`results`](https://github.com/dirt2901/Dirts-AI/tree/results) | Benchmark output archive (`ai-results/`) and generated `grading.txt` model ranking | [`results` README](https://github.com/dirt2901/Dirts-AI/blob/results/README.md), `ai-results/README.md` |
| [`ai-vm-framework`](https://github.com/dirt2901/Dirts-AI/tree/ai-vm-framework) | Hypervisor comparisons and per-hypervisor VM setup guides | [`ai-vm-framework` README](https://github.com/dirt2901/Dirts-AI/blob/ai-vm-framework/README.md), `vm-guides/README.txt` |
| [`finder`](https://github.com/dirt2901/Dirts-AI/tree/finder) | Draft implementation plan for Finder (planning only; no implementation yet) | [`finder` README](https://github.com/dirt2901/Dirts-AI/blob/finder/README.md), `PLAN.md` |

## Branch explanations

### `main` — repository overview

The default branch is the front door. It explains the project, lists the
roadmap, maps all six branches, and points to the right branch for each task.
It is intentionally the high-level guide rather than the detailed Ollama
runner manual; the hardened benchmark documentation lives on `ai-tester`.

### `ai-tester` — full test and benchmark toolbox

This is the working toolbox for local Ollama testing. It keeps the hardened
benchmark runners and launchers (including the `enter-prompt` front end), model
catalog and update scripts, tier-list append/prune logic, load verification,
test-matrix planning, grading updates, omit-list pruning, catalogs, and the
portable-copy instructions. Start here to run benchmarks or refresh models.

### `AI-Eval` — grading and evaluation

This branch holds `evaluate-results.py`, which finds ungraded runs, builds
blind grading packs, walks proposals one model at a time, validates grades, and
writes reports. It also keeps `eval-skip.txt` for deferred runs and the shared
model-management helpers. Start here to grade benchmark outputs.

### `results` — results archive and ranking

This branch stores curated run folders under `ai-results/` and the generated
`grading.txt` ranking with its append-only `UPDATE LOG`. It also carries a copy
of the benchmark runners and docs. Start here to inspect past model answers,
scores, and the current ranking.

### `ai-vm-framework` — VM and hypervisor guides

This branch compares hypervisors for Windows, Linux, and macOS hosts and
provides per-hypervisor `install.bat`, `steps-to-install.txt`, and `gotcha.txt`
guides, plus Hyper-V guest notes and network-policy reference. Start here when
setting up a VM to run the test tooling.

### `finder` — Finder implementation plan

This branch is currently planning only: it contains `PLAN.md` (draft for
approval) and a README summary. Finder is planned as a local, cross-platform
tool that indexes folders into a Fossil repository and serves a searchable
web page with change checks, duplicate detection, and empty/archive
highlighting. Start here to review or implement the plan.
