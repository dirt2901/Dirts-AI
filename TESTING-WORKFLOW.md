# Testing and grading workflow

The scripts in `C:\Users\dirt\tests` that keep the Ollama benchmark effort moving:

1. **update-test** - build `tested-matrix.csv`: what models and what prompts have been tested so far
2. **make-tests** - read that spreadsheet and generate **run-new-tests**, a script holding only the
   tests that have *not* been done yet
3. **run-new-tests** - run those missing tests through the normal benchmark runner
4. *(grade the new runs with `evaluate-results.py` in the AI-Eval worktree)*
5. **update-grades** - fold the new grades into `grading.txt`
6. **remove-omits** - add weak models to `omit-models.txt`, prune the tier lists, optionally uninstall

```
  update-test.py  ──►  catalogs\tested-matrix.csv
                              │
  make-tests.py   ──► run-new-tests.py  ──►  benchmark runner  ──►  new run folders
          (reads matrix)                                             │
                                                                     ▼
  update-grades.py ──► grading.txt          (after grading: evaluate-results.py)
                              │
  remove-omits.bat ──► omit-models.txt, models-*.txt pruned, optional uninstall
          │
          └───────────────►  update-test.py  (cycle starts again)
```

## The files

| File | Role |
| --- | --- |
| `update-test.py` + `.bat` / `.sh` / `.mac` | Builds `catalogs\tested-matrix.csv` from the run folders |
| `make-tests.py` + `.bat` / `.sh` / `.mac` | Reads the matrix, writes `run-new-tests.py` + its launchers |
| `run-new-tests.py` + `.bat` / `.sh` / `.mac` | **Generated.** Runs only the untested (model, prompt) pairs |
| `update-grades.py` + `.bat` / `.sh` / `.mac` | Refreshes `grading.txt` and appends the UPDATE LOG |
| `remove-low-scoring-models.py` + `remove-omits.bat` / `.sh` / `.mac` | The omit list, tier-list prune, optional uninstall |
| `catalogs\tested-matrix.csv` | **Output of update-test.** One row per model, one column per prompt |
| `grading.txt` | Local copy of the ranking; the canonical one is in `projects\results\` |
| `omit-models.txt` | Cumulative blocklist of models below the score threshold |
| `models-large.txt`, `models-small.txt`, `models-tiny.txt` | Tier lists used by the benchmark launchers |

The grading data itself lives in the results worktree:
`C:\Users\dirt\projects\results\ai-results\<machine>\...\ollama-run-*-outputs\`.
The grading tool (`evaluate-results.py`) lives in the AI-Eval worktree at
`C:\Users\dirt\projects\AI-Eval`.

Platform launchers: `.bat` on Windows, `.sh` on Linux, `.mac` on macOS (`bash remove-omits.mac`).
Every `.py` script can also be run directly with Python 3.7+.

## Before you start

- **Python 3.7+** on PATH (the launchers find `py -3` / `python3` / `python`).
- **Ollama running** on `http://127.0.0.1:11434` - needed by `make-tests` (installed models),
  `run-new-tests` (the benchmark), and `remove-omits` (uninstall).
- `C:\Users\dirt\tests` is **not a git repository**. The files that belong in version control
  (`grading.txt`, `eval-grades.csv`, run folders) live in `C:\Users\dirt\projects\results\`.

---

## 1. update-test - what has been tested so far

```powershell
cd C:\Users\dirt\tests
update-test.bat
```

Linux/macOS: `./update-test.sh` · `bash update-test.mac`

Scans every `*-outputs` run folder under `C:\Users\dirt\projects\results\ai-results` and rewrites
`C:\Users\dirt\tests\catalogs\tested-matrix.csv`.

```
model, 17+25, 200w-caching, reboot-plan, hypervisors, gforth-c89, gforth-6502, unknown-prompt, runs, prompts, avg
bonsai-2:27b, 100.0, 100.0, 99.5, 99.5, tested, tested, tested, 7, 7, 99.5
```

| Cell | Meaning |
| --- | --- |
| a number | that model's average score on that prompt across every run it appears in |
| failure label | `loop`, `slow`, `timeout`, `startup`, `idle`, `repeat-limit`, `metrics` or `error` - stamped from the run CSV for a failed attempt |
| `tested` | the model ran on that prompt but produced no scored answer and no classified failure (ungradable, or a run never graded/pending VM execution) |
| blank | never tested on that prompt |

- Prompt labels come from each run's `prompt.txt`. Runs with no `prompt.txt` go in `unknown-prompt`.
- `runs` = number of run folders the model appears in (counted by full run path, so the same run id
  on two machines counts as two runs).
- `prompts` = number of prompt columns with a non-blank cell. `avg` = average over all scored answers.

Options: `--root <ai-results>` to scan another tree, `--out <csv>` to write elsewhere,
`--dry-run` to report without writing.

Example output:

```
runs scanned : 36
models       : 485
prompt cols  : 17+25, 200w-caching, reboot-plan, hypervisors, gforth-c89, gforth-6502, unknown-prompt
written      : C:\Users\dirt\tests\catalogs\tested-matrix.csv
```

## 2. make-tests - turn the spreadsheet into a to-do list

```powershell
make-tests.bat
```

Linux/macOS: `./make-tests.sh` · `bash make-tests.mac`

Reads `catalogs\tested-matrix.csv`, works out the missing tests, and writes **`run-new-tests.py`**
(plus `run-new-tests.bat` / `.sh` / `.mac`) into `C:\Users\dirt\tests`.

What it considers:

- **Active prompts** = matrix columns where at least one model has a numeric score. That skips
  `unknown-prompt` and any column still awaiting VM results (execution-required tests are run
  through `grade-vm-testing`, not deferred text grading).
- **Candidate models** = every model in `/api/tags` (installed) minus anything in
  `omit-models.txt`. Removed models are never re-tested. **Base/text models are skipped too**: a
  model whose `/api/show` template is empty or just `{{ .Prompt }}` has no chat template, so it
  generates without stopping on a chat prompt and is left out of the plan.
- **Missing test** = a blank cell, or an installed model not in the matrix at all. A cell reading
  `tested` counts as tested.

```
spreadsheet : C:\Users\dirt\tests\catalogs\tested-matrix.csv (485 model rows)
active prompts: 17+25, 200w-caching, reboot-plan, hypervisors
skipped cols: unknown-prompt  (no numeric score any model - ungraded/unknown)
candidate models: 242 installed (omit-models excluded)
not tested   : 4 group(s), 523 model test(s)
  17+25          172 model(s)
  200w-caching   157 model(s)
  reboot-plan     10 model(s)
  hypervisors    184 model(s)
written      : C:\Users\dirt\tests\run-new-tests.py
```

Options: `--matrix <csv>`, `--runs-root <ai-results>`, `--api <url>`, `--omit <file>`,
`--out <script>`, `--dry-run`.

Re-run `make-tests` after every grading batch - it overwrites `run-new-tests.py` with a fresh plan.
Do not edit `run-new-tests.py` by hand; edit the inputs and regenerate.

## 3. run-new-tests - run the missing tests

```powershell
run-new-tests.bat --dry-run      # show the plan
run-new-tests.bat                # asks [y/N] before starting
run-new-tests.bat --yes          # no confirmation
run-new-tests.bat --only 17+25   # one prompt group only
```

Linux/macOS: `./run-new-tests.sh` · `bash run-new-tests.mac`

It runs each prompt group through the normal benchmark runner, only for the models that are missing:

- **Windows:** `powershell -File enter-prompt-models-spreadsheet-safe.ps1 -Prompt "..." -Model "a,b,..." -Yes`
- **Linux/macOS:** `python ollama-bench.py --prompt "..." --model "a,b,..." --yes`

Each group is one runner invocation. Output lands where the runner always puts it (`results\`).
Other options: `--api <url>`, `--mode {chat,generate}`, `--num-ctx N`, and for resuming an
interrupted batch `--exclude name1,name2` / `--exclude-csv <results.csv>` (drop models already done).

Requests stream (`stream=true`), with three independent limits:
- **Startup** (`-StartupTimeoutSec` / `--startup-timeout`, default 900s): no stream data at all
  (model loading / first token) -> `notes: startup timeout: no stream data within 900s ...`.
- **Idle** (`-IdleTimeoutSec` / `--idle-timeout`, default 180s): generation started but no new
  chunk arrived -> `notes: stalled: no stream output for 180s after N tokens`.
- **Total** (`-TimeoutSec` / `--timeout`, default 10800s = 3h): still streaming past the wall
  clock -> `notes: timed out after 10800s total; still streaming (N tokens received)`.

Early guardrails run before the 3-hour safety net:
- **Repetition loop:** normalized rolling window (last ~60 words; 4-word shingles, repeated
  lines/sentences, template tokens, number chains) confirmed across consecutive checks ->
  `notes: guardrail: repetition loop detected after N tokens (...)`.
- **Low output rate:** streaming below `-MinTokensPerSec` / `--min-tokens-per-sec` (default `1.0`
  tok/s) after `-SlowMinSeconds` / `--slow-min-seconds` (default `60s`) and `-SlowMinTokens` /
  `--slow-min-tokens` (default `5` tokens) ->
  `notes: guardrail: low output rate X tok/s < 1.00 tok/s after N tokens in Ts`. Set the rate to
  `0` to disable this low-rate guardrail.

Any timeout or guardrail stop becomes an `error` row and the batch moves on to the next model;
the 3-hour total limit remains for cases that slip past the filters. Progress lines
(`progress [i/n] model: N tokens in Xs (...)`) print every `-ProgressSec` / `--progress-interval`
seconds (default 30; set 0 to disable) and do not change the CSV.

If nothing is missing, it prints *"Nothing to run: every active prompt is already tested..."* and exits 0.

## 4. Grade the new runs

After `run-new-tests` has produced new run folders, grade them with the evaluator in the AI-Eval
worktree (`C:\Users\dirt\projects\AI-Eval\evaluate-results.py`).

### Canonical `eval-template.md` templates

Grading reference answers live in Chief, one folder per prompt:

```text
C:\Users\dirt\chief\folder-chief-main\chief\grading\templates\
  README.md
  manifest.json
  <prompt-key>\
    prompt.txt
    eval-template.md
    meta.json
    history\
```

`test-grade.py` runs a template preflight inside main-machine step 4 (and via
`test-grade.py --templates-only`):

- Missing prompts get a new canonical `eval-template.md`.
- Existing prompts reuse their template, keyed by prompt content hash.
- Templates due for their monthly refresh are regenerated and the old version archived.
- A changed prompt creates a new prompt key; the old folder is preserved.
- Before grading a run, the canonical `eval-template.md` is copied into that run folder as a
  snapshot. The grader reads the snapshot and must not modify it.
- A missing canonical template stops grading before any run is graded.

Portable mode does not touch Chief templates or grade runs; its step 4 only copies
`grading.txt`. Every portable local output path resolves from the script's own folder
(`results\`, `catalogs\`, `grading.txt`, `omit-models.txt`), so the local folder can move
between machines without editing paths. Portable step 1 and step 4 copy the canonical
`catalogs\tested-matrix.csv` and `grading.txt` from `Z:\ai-test-scripts` by default; if Z:
is unreachable they keep the existing local copies. Pass `--portable-source <folder>` to
use a different source folder/share.

```powershell
python C:\Users\dirt\tests\test-grade.py --templates-only --dry-run
python C:\Users\dirt\tests\test-grade.py --templates-only
```

Standard grading flow:

```
evaluate-results.py                    # list untested runs; pick one by number
evaluate-results.py 3                  # copy template snapshot + write blind eval-input.md + eval-key.csv
evaluate-results.py --run <folder> --review      # step through proposals one model at a time
evaluate-results.py --run <folder> --accept-all  # or accept every proposal
evaluate-results.py --run <folder> --check --report
```

Each graded folder ends up with its `eval-template.md` snapshot, `eval-grades.csv` and
`eval-report.md`.

**Execution-required tests** (compiling, code generation, programming-language translation, or
any other requirement for running programs that are not allowed to run on the host) are not
graded by text and are not parked via `eval-skip.txt`. Run them through
`C:\Users\dirt\projects\AI-Eval\grade-vm-testing.bat` / `grade-vm-testing.ps1 -Mode Run` on the
Windows 11 host: it tests them inside the `Win11`, `Linux` and `GhostBSD` Hyper-V VMs, saves each
result, reverts the VMs, and writes smoke grades (pass = 75, fail = 50). On Linux/macOS hosts, do
not compile or execute generated programs on the host; route these tests to the Windows 11 VM
grading workflow. Full detail: `C:\Users\dirt\projects\AI-Eval\grade-vm-testing.README.md` and
`C:\Users\dirt\projects\AI-Eval\docs\evaluate-results.md`.

## 5. update-grades - fold the new grades into grading.txt

```powershell
cd C:\Users\dirt\tests
update-grades.bat
update-grades.bat --dry-run
```

Linux/macOS: `./update-grades.sh` · `bash update-grades.mac`

Reads every `eval-grades.csv` under `ai-results`, recomputes the ranking in
`C:\Users\dirt\projects\results\grading.txt`, and **appends an `UPDATE LOG` entry** for each run not
already logged. Earlier log lines are kept verbatim; running it again adds nothing.

After writing `C:\Users\dirt\projects\results\grading.txt`, `update-grades.py` also copies
the finished file to `Z:\ai-test-scripts\grading.txt` when that portable folder exists, so the
portable copy stays in step. Pass `--portable-dir <folder>` to copy elsewhere, or
`--portable-dir ""` to skip the copy. A missing portable folder is skipped without failing.

```
grading.txt  : C:\Users\dirt\projects\results\grading.txt
runs found   : 34 (34 already logged, 0 new)
models       : 327 scored, 158 unscored
grading.txt already up to date
```

A new run appends one line under `UPDATE LOG`:

```
ADDED 20261215-1542 5600/results/ollama-run-20261210-162906548-973c-outputs models=142 correct=78 incorrect=62 ungradable=2 avg=60.5
```

`grading.txt` has three sections: the full worst-to-best ranking, the same limited to models with
3+ scored answers, and `NO SCORE AT ALL` for models that never produced a usable answer. Below the
ranking is the append-only `UPDATE LOG`.

Options: `--root <ai-results>`, `--out <grading.txt>`, `--portable-dir <folder>`, `--dry-run`.

`remove-omits` keeps a copy of `grading.txt` in `C:\Users\dirt\tests\` and **syncs it from the
results worktree** whenever the worktree copy is newer (or the local one is missing), so the folder
can be moved to another machine and still work.

## 6. remove-omits - below-threshold models

```powershell
cd C:\Users\dirt\tests
remove-omits.bat
```

Linux/macOS: `./remove-omits.sh` · `bash remove-omits.mac`  (runs `remove-low-scoring-models.py`)

1. Syncs `grading.txt` from the results worktree if needed.
2. Merges every model scoring **below 70** (`--threshold`) into `omit-models.txt` - the file is
   **cumulative**: earlier names are never dropped, only added to. Edit the file by hand to un-list one.
3. Deletes those names from `models-large.txt`, `models-small.txt`, `models-tiny.txt` (deletions only).
4. Then asks what to remove:

```
What should I remove?
  [Enter]  nothing - write omit-models.txt only
  low      - every model scoring below 70 (asks y/N)
  all      - the same plus every model with no usable answer
>
```

- **Enter** - write the list, remove nothing
- **low** - list the installed models below 70, ask `[y/N]`, uninstall them with `/api/delete`
- **all** - same, plus every installed model that never produced a usable answer
- anything else / EOF - *"Nothing done."*

Each uninstall is verified against `/api/tags`. Ungraded models only join `omit-models.txt` when an
`all` removal is actually confirmed. When stdin is not a terminal (piped, scripted) the prompt is
skipped and nothing is removed.

Non-interactive flags (for deliberate scripted use):

| Flag | Effect |
| --- | --- |
| `--remove` | uninstall the listed models (still asks y/N unless `--yes`) |
| `--yes` | skip the confirmation prompt |
| `--include-ungraded` | also include never-answered models in the list |
| `--threshold N` | score below which a model is omitted (default 70) |
| `--dry-run` | write the list, never remove (default behaviour) |
| `--no-prune` | leave the tier lists untouched |
| `--no-sync` | do not refresh the local `grading.txt` copy |
| `--interactive` | force the question even when stdin is not a terminal |
| `--grading`, `--out`, `--api`, `--allow-remote` | paths and endpoint overrides |

Nothing reads a model from disk here: `remove-omits` only uninstalls via Ollama's HTTP API, and
`ollama-clean-models.py` already drops `omit-models.txt` entries (`--omit`) when building the clean
catalog, so omitted models are not offered for download again.

## One full cycle

```powershell
# Windows
cd C:\Users\dirt\tests
update-test.bat                      # refresh tested-matrix.csv
make-tests.bat                       # regenerate run-new-tests from it
run-new-tests.bat --dry-run          # inspect the plan
run-new-tests.bat                    # run it (asks y/N)
#   ... grade the new run folders with evaluate-results.py in AI-Eval ...
update-grades.bat                    # fold new grades into grading.txt
remove-omits.bat                     # update omit list, prune tier lists, optionally uninstall
```

```bash
# Linux / macOS
cd ~/tests
./update-test.sh; ./make-tests.sh; ./run-new-tests.sh --dry-run
#   ... run, grade, then:
./update-grades.sh; ./remove-omits.sh
```

## Rules and gotchas

- **Do not hand-edit the generated files.** `tested-matrix.csv` is rewritten by `update-test`, and
  `run-new-tests.py` + its launchers are overwritten by `make-tests`. Change the inputs instead.
- **`run-new-tests.py` is a snapshot of the plan at generation time.** After new runs are graded,
  re-run `make-tests` to get the next batch.
- **Each request streams with startup, idle and total limits** (defaults 900s / 180s / 10800s).
  A silent stall fails on idle timeout, a model that never produces a first chunk fails on
  startup timeout, and a runaway still producing tokens fails on the 3-hour total ceiling; each
  becomes an `error` row and the batch continues.
- **A fresh machine** needs `remove-omits`'s `tests` folder contents plus, for `run-new-tests`,
  the benchmark runner files (`ollama-bench.py`, `enter-prompt-models-spreadsheet-safe.ps1`,
  `models-*.txt`) that are already in `tests`.
- **Execution-required tests use `grade-vm-testing`.** Any test that requires compiling, code
  generation, programming-language translation, or any other requirement for running programs
  that are not allowed to run on the host goes through the VM workflow in
  `C:\Users\dirt\projects\AI-Eval` (`grade-vm-testing.bat` on the Windows 11 host; Hyper-V VMs
  `Win11`, `Linux`, `GhostBSD`). Do not execute generated programs on the host and do not use
  `eval-skip.txt` as a substitute for execution testing. Linux/macOS portable hosts also route
  these tests to the Windows 11 VM workflow (no macOS Hyper-V guest exists). Once VM results are
  graded, the corresponding prompt column becomes numeric and enters the active plan.
- **`grading.txt` lives in the results worktree** and is committed on the `results` branch; the copy
  in `C:\Users\dirt\tests\` is synced by `remove-omits`. `update-grades` always writes the worktree
  copy (unless `--out` says otherwise).
- **`omit-models.txt` only grows** by design; to test a model again, delete its line.
- **`remove-omits` running on a machine with no installed models** will say *"Nothing to remove: all
  N listed model(s) are already uninstalled."* - that is expected, not an error.
- The launchers `.bat` pause only when started by double-click; `NO_PAUSE=1` skips that for scripts.

## Quick troubleshooting

| Symptom | Cause / fix |
| --- | --- |
| `make-tests: spreadsheet not found` | run `update-test` first; it writes `catalogs\tested-matrix.csv` |
| `make-tests: /api/tags` error | Ollama is not running at `http://127.0.0.1:11434` |
| `run-new-tests` prints "Nothing to run" | every active prompt is already tested for every installed model |
| `grading.txt not found` | run `update-grades` first, or pass `--grading <path>` |
| `remove-omits` says *already uninstalled* | expected - the listed models were removed earlier |
| a model is still offered for download | check it is not listed in `omit-models.txt` and re-run `remove-omits` |
| `console window closed instantly` | the tool paused only on double-click; run it from a terminal |
| a model seems to sit for hours | watch the progress lines; if they keep advancing it is slow/runaway (total 3h cap), if they stop it fails after the idle or startup timeout |
