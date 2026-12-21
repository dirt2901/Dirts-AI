# Dirts-AI — finder branch: Finder implementation plan

This branch is the planning branch for **Finder**. It currently contains only
[`PLAN.md`](PLAN.md); no implementation has started yet.

## Repository branches

| Branch | What it holds |
| --- | --- |
| [`main`](https://github.com/dirt2901/Dirts-AI/tree/main) | Repository overview: roadmap, branch map, and how the branches fit together |
| [`AI-Eval`](https://github.com/dirt2901/Dirts-AI/tree/AI-Eval) | Grading workflow (`evaluate-results.py`) plus the shared model-management helpers |
| [`ai-tester`](https://github.com/dirt2901/Dirts-AI/tree/ai-tester) | Full test toolbox: model updates, verification, test planning, grading updates, omit pruning, portable bundle |
| [`ai-vm-framework`](https://github.com/dirt2901/Dirts-AI/tree/ai-vm-framework) | Hypervisor comparison guides and per-hypervisor VM setup guides |
| [`finder`](https://github.com/dirt2901/Dirts-AI/tree/finder) | Draft implementation plan for the Finder local file-index/search tool (planning only) |
| [`results`](https://github.com/dirt2901/Dirts-AI/tree/results) | `ai-results/` benchmark output archive and `grading.txt` model ranking |

## What Finder is planned to be

Finder is a small, local, cross-platform command-line tool that registers
folders, scans file metadata, and publishes a searchable web page served by
[Fossil](https://fossil-scm.org/) from the same `finder.fossil` repository that
stores the index.

Planned v1 capabilities:

- Interactive add/remove/rescan of folders with no Fossil knowledge required.
- Filename/pattern/path search showing the full path of every match.
- Change checks on later scans: **New**, **Altered**, **Deleted**, with
  offline/unreadable roots kept at their previous baseline.
- On-demand duplicate-file grouping by content, reporting potentially
  reclaimable space without deleting anything.
- Always-on highlighting for zero-byte files and empty folders (bright purple),
  and recognized archives that contain at least one file entry (orange).
- Status colors paired with text labels/symbols: green New, yellow Altered,
  red Deleted, white Regular, blue Duplicate, bright purple Empty, orange Archive.
- Offline/local-only operation; metadata-first by default, optional content
  fingerprinting, and no file contents copied into the repository.
- OS-native installer scripts that check for Python 3.9+ and Fossil 2.26+ and
  ask before installing prerequisites; Finder data lives in its own data home.

## Planned architecture

| Decision | Choice |
| --- | --- |
| Language | Python 3.9+, standard library only, single `finder.py` + thin Windows/POSIX launchers |
| Store | One Fossil repository `<finder-home>/finder.fossil` |
| Data storage | Fossil unversioned files (UV) under `finder/...`; latest-only, no checkouts |
| Search | Client-side JavaScript in a Fossil-served page over compact JSON shards |
| Serving | `fossil ui` / `fossil server --localhost`, loopback only |
| Installer | `install.cmd` + `install.ps1` (Windows) or `install.sh` (Linux/macOS) |

## Plan status

`PLAN.md` is marked **Draft for approval** (dated 2026-12-20) and covers goals,
non-goals, Fossil storage/serving, the interactive menu, web page views, CLI
commands, data formats, change/duplicate/archive rules, security, testing,
work phases, risks, and open decisions. Review or update the plan there before
starting implementation.
