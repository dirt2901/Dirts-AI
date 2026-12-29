# Dirts-AI

This is the place where I post all my AI projects.

Each branch has its own README with the details for that branch. This page is
the repository overview and branch guide.

## Branch map

| Branch | Role | Details |
| --- | --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Repository landing page: overview, branch map, and how the pieces fit together | This README |
| [`ai-tester`](https://github.com/dirt2901/Dirts-AI/tree/ai-tester) | Full test and benchmark toolbox: hardened runners, model updates, list pruning, test planning, grading updates, omit pruning, catalogs, portable workflow | [`ai-tester` README](https://github.com/dirt2901/Dirts-AI/blob/ai-tester/README.md), `TESTING-WORKFLOW.md`, `README-PORTABLE.md` |
| [`AI-Eval`](https://github.com/dirt2901/Dirts-AI/tree/AI-Eval) | Blind grading and reporting, plus the shared model-management helpers | [`AI-Eval` README](https://github.com/dirt2901/Dirts-AI/blob/AI-Eval/README.md), `docs/evaluate-results.md` |
| [`results`](https://github.com/dirt2901/Dirts-AI/tree/results) | Benchmark output archive (`ai-results/`) and generated `grading.txt` model ranking | [`results` README](https://github.com/dirt2901/Dirts-AI/blob/results/README.md), `ai-results/README.md` |
| [`ai-vm-framework`](https://github.com/dirt2901/Dirts-AI/tree/ai-vm-framework) | Hypervisor comparisons and per-hypervisor VM setup guides | [`ai-vm-framework` README](https://github.com/dirt2901/Dirts-AI/blob/ai-vm-framework/README.md), `vm-guides/README.txt` |
| [`finder`](https://github.com/dirt2901/Dirts-AI/tree/finder) | Draft implementation plan for Finder (planning only; no implementation yet) | [`finder` README](https://github.com/dirt2901/Dirts-AI/blob/finder/README.md), `PLAN.md` |
| [`niah`](https://github.com/dirt2901/Dirts-AI/tree/niah) | NIAH (Needle In A Haystack): system scanner, report, and sandbox-tested fixes with a cross-platform installer and VM test harness | [`niah` README](https://github.com/dirt2901/Dirts-AI/blob/niah/README.md), `NIAH.md`, `INSTALL.md` |

## Branch explanations

### `main` — repository overview

The default branch is the front door. It introduces the project, maps all seven
branches, and points to the right branch for each task. It is intentionally the
high-level guide rather than the detailed Ollama runner manual; the hardened
benchmark documentation lives on `ai-tester`.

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

### `niah` — NIAH (Needle In A Haystack)

NIAH scans the computer it is installed on, reports errors and recommendations,
and offers fixes. Every automatic fix is rehearsed first in a temporary `niah`
sandbox; if the rehearsal fails, nothing on the real system changes. The branch
has Windows, Linux, and macOS probes, a cross-platform dependency-aware
installer, a Hyper-V VM installer test harness, and the archived debugging
scripts and findings. Start here to install, run, or test NIAH.
