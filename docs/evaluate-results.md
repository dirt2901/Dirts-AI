# evaluate-results.py

Picks an Ollama run that has not been graded yet, prepares it for grading, and
turns the grades into a report. It does **not** judge the answers: the judging is
done by the grader that reads the prepared file (in this installation, the
OpenCode agent), because correctness is a judgement call rather than something a
script can compute.

Grading is deliberately split into two halves so the spreadsheet is auditable:

```
Chief    ->  canonical eval-template.md per prompt (refreshed monthly)
you      ->  evaluate-results.py          pick a run, copy template snapshot + make blind pack
grader   ->  reads eval-template.md + eval-input.md, writes eval-proposals.csv
you      ->  evaluate-results.py --review accept or override each score, one at a time
you      ->  evaluate-results.py --check --report
```

## What a run folder is

An Ollama benchmark run writes one folder per run:

```
<results>/<machine>/<task>/ollama-run-<runid>-outputs/
    prompt.txt                 the prompt, when the run recorded one
    N-<model>.txt              one file per model, answer (+ thinking) inside
<results>/<machine>/<task>/ollama-run-<runid>.csv     the metrics
<results>/<machine>/<task>/ollama-run-<runid>.done
<results>/<machine>/<task>/ollama-run-<runid>-failed.txt
```

Only folders whose name ends in `-outputs` and that contain at least one `.txt`
file are treated as runs. Older runs have no `prompt.txt`; nothing is invented
for them.

## What it does, in order

1. **Find runs.** Walk the results root (`--root`, repeatable; default is the
   `results` folder beside this script), collecting every `*-outputs` folder.
2. **Hide what is done.** A folder counts as tested when it holds
   `eval-grades.csv`. Tested folders are never offered again.
3. **Separate what cannot be graded.** A folder with no `prompt.txt` is reported
   separately, with `--mark-ungradable` to retire it.
4. **Let you pick.** Numbered list, one prompt preview per row; blank cancels.
5. **Prepare the pack and template snapshot.** `evaluate-results.py` locates the
   prompt's canonical template in Chief (`chief\grading\templates\<prompt-key>\`)
   and copies it into the run folder as `eval-template.md` (or verifies the existing
   snapshot matches). `eval-input.md` holds the prompt verbatim, the grading scale,
   the template reference, and every model's answer, each clipped to `--max-chars`
   characters (default 1200; `0` for no limit, `--keep-thinking` adds reasoning).
   If the canonical template is missing, preparation fails; run the template
   preflight in `test-grade.py --templates-only` first.
6. **Hide the identities.** By default the pack is **blind**: models appear as
   `Model 01`, `Model 02`, … in a shuffled order, with no names, sizes, speeds or
   file names, so the grader scores the answer rather than the reputation. The
   mapping goes to `eval-key.csv`. `--show-names` turns this off.
7. **Review one at a time.** `--review` walks the proposals model by model: it
   shows the answer, the proposed score, verdict and reason, and waits for
   `Enter` to accept, a number to override, `s` to skip or `q` to stop. Every
   decision is written immediately, so a folder can be finished across several
   sittings and picked up where it stopped.
8. **Check the grades.** `--check` validates the spreadsheet: right columns,
   every model in the folder covered, scores whole numbers in 0-100, verdicts
   from the fixed set, a reason on every row.
9. **Report.** `--report` writes `eval-report.md`: counts by verdict, the
   average, and a full ranking table.

## Command lines

```sh
# list what is left to grade (also the default with no arguments)
python3 evaluate-results.py

# include the runs already tested, with their averages
python3 evaluate-results.py --all

# prepare run number 3 from the list
python3 evaluate-results.py 3

# work on a folder directly, wherever it lives
python3 evaluate-results.py --run "<run folder>"

# retire runs that have no prompt.txt so they stop appearing
python3 evaluate-results.py --mark-ungradable

# validate the spreadsheet, then build the report
python3 evaluate-results.py --run "<run folder>" --check --report

# step through the proposals one model at a time (resumable)
python3 evaluate-results.py --run "<run folder>" --review

# see how far each folder has got, from the files on disk
python3 evaluate-results.py --status
python3 evaluate-results.py --status --run "<run folder>"

# heartbeat while a long grading pass runs (default every 30s, Ctrl-C to stop)
python3 evaluate-results.py --watch
python3 evaluate-results.py --watch 10 --run "<run folder>"

# score with model names visible instead of blind
python3 evaluate-results.py 3 --show-names

# scan a different results tree
python3 evaluate-results.py --root C:\Users\dirt\tests\results
```

`--dry-run` reports what would change and writes nothing. `--force` overwrites an
existing `eval-input.md`.

## Files it writes, and where

Everything goes **into the run folder being graded**, so a folder carries its own
verdict:

| File | Written by | Contents |
| --- | --- | --- |
| `eval-input.md` | this script | prompt, grading scale, template reference, every model's answer (blind by default) |
| `eval-key.csv` | this script | `blind` label → real model; **the grader must not open it while scoring** |
| `eval-proposals.csv` | the grader | `blind,score,verdict,reason` — one row per model |
| `eval-template.md` | copied from Chief by this script | canonical reference answer + scoring rubric snapshot |
| `eval-grades.csv` | `--review` | `model,score,verdict,reason` — real names restored |
| `eval-report.md` | this script (`--report`) | counts, average, ranking table |
| `eval-skip.txt` | you | runs to leave alone (one substring per line) |

The canonical templates are managed by `test-grade.py` and stored at:

```text
C:\Users\dirt\chief\folder-chief-main\chief\grading\templates\<prompt-key>\
```

Each prompt subfolder holds `prompt.txt`, `eval-template.md`, `meta.json` and a
`history\` folder. Templates are reused by prompt hash, refreshed monthly, and
copied into each ungraded run as a snapshot before grading. The grader reads the
snapshot and must not modify it.

`eval-grades.csv` is also the "done" marker, which is why the picker can hide
finished runs without a separate database.

## The grading scale

| Verdict | Meaning |
| --- | --- |
| `correct` | answers the prompt fully and accurately |
| `partial` | right direction, but incomplete, vague or with a real error |
| `incorrect` | wrong, off-topic, refuses, or fails the task |
| `ungradable` | no usable output, or the model errored |

`score` is a whole number, 0-100, required for `correct`/`partial`/`incorrect`
and blank for `ungradable`. `--check` enforces all of that.

A short answer can be right: a 23-byte `--- response --- 42` is a full-marks
answer to "what is 17 + 25". Length, speed and model size are not scoring
criteria — the answer is.

## Watching a long grading pass

Grading is not done by this script, so the script sits idle while the grader works.
That makes "is it stuck?" a fair question, and `--status` answers it from the files
on disk:

```
...llama-run-20261211-063742209-65c3-outputs graded 5/43  proposed 43  left 38  last change 34m ago  review in progress
```

Each row reports the model count, how many proposals exist, how many are graded,
what is left, how long ago the folder last changed, and a state:

| State | Meaning |
| --- | --- |
| `awaiting proposals` | pack written, grader has not proposed anything yet |
| `ready to review` | proposals exist, nothing accepted yet |
| `review in progress` | some models graded, the rest are waiting |
| `complete` | every model has a verdict |
| `ungradable` | every row is `ungradable` (typically no prompt) |

`--watch` repeats that line with a timestamp, so an idle-looking terminal still
proves liveness:

```
[07:37:49] ...graded 5/43  proposed 43  left 38  last change 34m ago  review in progress
[07:38:19] ...graded 5/43  proposed 43  left 38  last change 34m ago  review in progress
```

If `last change` keeps climbing while `graded` stays put, nothing is happening — that
is real information, not a hang. `--review` also prints `[n of total]` on every model
so you always know where you are.

## Deferred runs (`eval-skip.txt`)

Some tasks cannot be judged by reading an answer. Building a compiler in gforth is
the example: whether the code works is a question for a compiler and a test harness,
not for a reader. These are **not** left as deferred text grades anymore: they are
handled by the VM execution workflow below.

Tests that require **compiling, code generation, programming-language translation, or
any other requirement for running programs that are not allowed to run on the host**
must use **`grade-vm-testing`** (see
[`grade-vm-testing.README.md`](../grade-vm-testing.README.md)):

- **Windows 11 host:** `grade-vm-testing.bat` starts an HTTP endpoint, snapshots and
  boots the Win11, Linux and GhostBSD Hyper-V VMs, pauses for VMConnect login, runs
  the selected tests via the short bootstrap command, polls each uploaded result,
  saves it, reverts the VM snapshots, and writes pass/fail smoke grades (pass = 75,
  fail = 50) plus workflow refresh.
- **Linux / macOS hosts:** do not run generated code on the host; use the portable
  benchmark scripts only for allowed prompt runs and route execution-required tests
  to the Windows 11 `grade-vm-testing` workflow (no macOS Hyper-V guest is present).

`eval-skip.txt` remains for other runs that cannot be text-graded; it should not be
used as a substitute for running execution-required tests in the VM workflow.
It holds one substring per line, matched case-insensitively against the
run's path **and** its prompt text. Comments start with `#`.

A deferred run:

- never appears in the picker,
- is listed separately as `Deferred - matched a line in eval-skip.txt`,
- shows as `deferred (skip pattern: ...)` in `--status`,
- is never touched by `--mark-ungradable`, and
- is refused by prepare with exit 1 unless `--force` is given.

## What it refuses to do

- **It never reveals model names to the grader** unless `--show-names` is passed:
  the pack carries `Model 01`, `Model 02`, … in a shuffled order, and the mapping
  is kept in `eval-key.csv`.
- **It never invents a prompt.** No `prompt.txt` means no grading, reported and
  optionally marked ungradable.
- **It never guesses a score.** It writes the pack and validates grades; the
  judgement is recorded by the grader with a reason on every row.
- **It never re-offers a tested run** while the grades file is present. Delete
  `eval-grades.csv` to make a folder testable again.
- **It does not touch other branches, other projects, or anything outside the
  run folder** it was pointed at.
- **It writes nothing without a pick,** except with `--mark-ungradable`.

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | listed, prepared, checked, reported, or cancelled with a blank line |
| `1` | problem: missing root, bad number, already tested, invalid grades |
| `2` | interrupted (Ctrl-C) |

## Requirements

Python 3.7 or newer, standard library only. No Ollama connection is needed —
everything is read from the run folders on disk.
