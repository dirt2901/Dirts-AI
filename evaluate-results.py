#!/usr/bin/env python3
"""Pick a result folder, prepare it for grading, and report the grades.

An Ollama benchmark run writes one folder per run, named "<something>-outputs",
holding one "N-<model>.txt" file per model. A grading spreadsheet is produced
later by a grader that reads the prompt and each model's answer.

This script does the mechanics around that grading, never the judging itself:

  1. find every run folder under a results root,
  2. hide the ones that already carry eval-grades.csv ("tested"),
  3. let you pick one interactively, or pass --run,
  4. require a prompt.txt before anything is graded - a run without one is
     reported and, with --mark-ungradable, marked ungradable so it stops
     appearing,
  5. copy the prompt's canonical eval-template.md from Chief into the run
     folder as a snapshot, and write eval-input.md: the prompt plus every
     model's answer, ready for the grader (this harness's OpenCode agent) to read,
  6. --report turns a finished eval-grades.csv into eval-report.md.

Grading scale, fixed here so every run is comparable:
    score   0-100, whole number
    verdict correct | partial | incorrect | ungradable
    reason  one line explaining the score

The grader writes eval-grades.csv into the run folder. Its presence is what
makes the folder "tested", so the picker never offers it again.

Usage:
    python3 evaluate-results.py
    python3 evaluate-results.py 3
    python3 evaluate-results.py --run C:\\path\\to\\ollama-run-...-outputs
    python3 evaluate-results.py --all
    python3 evaluate-results.py --mark-ungradable
    python3 evaluate-results.py --run <folder> --report
    python3 evaluate-results.py --run <folder> --check
    python3 evaluate-results.py --root C:\\Users\\dirt\\tests\\results

Launchers for each platform:
    evaluate-results.bat / .sh / .mac
"""
import argparse
import csv
import random
import re
import sys
import time
from datetime import datetime
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
if str(SCRIPT_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPT_DIR))
import eval_templates as template_store

GRADE_FILE = "eval-grades.csv"
TEMPLATE_FILE = "eval-template.md"
REPORT_FILE = "eval-report.md"
PACK_FILE = "eval-input.md"
KEY_FILE = "eval-key.csv"
PROPOSAL_FILE = "eval-proposals.csv"
SKIP_FILE = "eval-skip.txt"
PROMPT_FILE = "prompt.txt"

GRADE_COLUMNS = ["model", "score", "verdict", "reason"]
VERDICTS = ("correct", "partial", "incorrect", "ungradable")
TESTED_VERDICTS = ("correct", "partial", "incorrect")

THINKING_MARK = "--- thinking ---"
RESPONSE_MARK = "--- response ---"
OUTPUT_NAME = re.compile(r"^(\d+)-(.+)\.txt$", re.IGNORECASE)


class EvalError(Exception):
    pass


def read_text(path):
    return path.read_text(encoding="utf-8", errors="replace").replace("\r\n", "\n")


def short(text, limit):
    """One-line preview, safe for a list row."""
    flat = " ".join(text.split())
    if len(flat) <= limit:
        return flat
    return flat[: limit - 1].rstrip() + "\u2026"


def normalise_model(name):
    """Filename tag <-> model id. Files rename ':' and '/' to '_'."""
    return name.replace(":", "_").replace("/", "_")


def split_answer(text):
    """Return (thinking, response) from a stored model output.

    Newer runs write '--- thinking ---' and '--- response ---' sections; older
    ones hold the answer alone.
    """
    thinking = ""
    response = text
    if RESPONSE_MARK in text:
        head, _, tail = text.partition(RESPONSE_MARK)
        response = tail
        if THINKING_MARK in head:
            thinking = head.partition(THINKING_MARK)[2]
        else:
            thinking = head
    elif THINKING_MARK in text:
        head, _, tail = text.partition(THINKING_MARK)
        response = ""
        thinking = tail
    return thinking.strip(), response.strip()


class Run:
    """One run folder and everything needed to grade it."""

    def __init__(self, folder, root):
        self.folder = folder
        self.root = root
        try:
            self.name = folder.relative_to(root).as_posix()
        except ValueError:
            self.name = folder.name
        self.run_id = folder.name
        if self.run_id.endswith("-outputs"):
            self.run_id = self.run_id[: -len("-outputs")]
        self.prompt_path = folder / PROMPT_FILE
        self.grade_path = folder / GRADE_FILE
        self.skip_pattern = None
        self.models = []

    @property
    def has_prompt(self):
        return self.prompt_path.is_file()

    @property
    def tested(self):
        return self.grade_path.is_file()

    @property
    def prompt(self):
        return read_text(self.prompt_path).strip() if self.has_prompt else ""

    @property
    def csv_path(self):
        sibling = self.folder.parent / (self.folder.name[: -len("-outputs")] + ".csv")
        if sibling.is_file():
            return sibling
        base = self.folder.parent / (self.run_id + ".csv")
        return base if base.is_file() else None


def spreadsheet_rows(run):
    """Rows from the run's metrics spreadsheet, keyed by model id."""
    path = run.csv_path
    if path is None:
        return []
    try:
        with path.open("r", encoding="utf-8-sig", newline="") as handle:
            return list(csv.DictReader(handle))
    except OSError:
        return []


def collect_models(run):
    """Merge the output files with the spreadsheet rows.

    The spreadsheet is the authority for status and metrics; files carry the
    answers. A model can appear in either place and still be listed, because
    a missing answer is itself something the grader must see.
    """
    by_tag = {}
    for row in spreadsheet_rows(run):
        model = (row.get("model") or "").strip()
        if not model:
            continue
        by_tag[normalise_model(model)] = {
            "model": model,
            "index": to_int(row.get("run_index"), 0),
            "file": None,
            "status": (row.get("status") or "").strip() or "unknown",
            "eval_rate": (row.get("eval_rate") or "").strip(),
            "response_chars": (row.get("response_chars") or "").strip(),
            "notes": (row.get("notes") or "").strip(),
            "thinking": "",
            "response": "",
        }

    for path in sorted(run.folder.glob("*.txt"), key=natural_key):
        if path.name.lower() == PROMPT_FILE:
            continue
        match = OUTPUT_NAME.match(path.name)
        if not match:
            continue
        index = int(match.group(1))
        tag = match.group(2)
        thinking, response = split_answer(read_text(path))
        entry = by_tag.get(tag)
        if entry is None:
            entry = {
                "model": tag.replace("_", ":"),
                "index": index,
                "file": None,
                "status": "output only",
                "eval_rate": "",
                "response_chars": str(len(response)),
                "notes": "",
                "thinking": "",
                "response": "",
            }
            by_tag[tag] = entry
        entry["file"] = path.name
        entry["thinking"] = thinking
        entry["response"] = response

    models = sorted(by_tag.values(), key=lambda m: (m["index"], m["model"].lower()))
    for number, entry in enumerate(models, start=1):
        entry["position"] = number
    run.models = models
    return models


def natural_key(path):
    match = OUTPUT_NAME.match(path.name)
    return (int(match.group(1)), path.name.lower()) if match else (10**9, path.name.lower())


def to_int(value, default=None):
    try:
        return int(str(value).strip())
    except (TypeError, ValueError):
        return default


def discover(roots):
    """Every run folder under the given roots, in a stable order."""
    runs = []
    seen = set()
    for root in roots:
        if not root.is_dir():
            raise EvalError("Results root not found: %s" % root)
        for folder in sorted(root.rglob("*-outputs")):
            if not folder.is_dir():
                continue
            resolved = folder.resolve()
            if resolved in seen:
                continue
            if not any(folder.glob("*.txt")):
                continue
            seen.add(resolved)
            runs.append(Run(folder, root))
    return runs


def default_roots():
    for candidate in (SCRIPT_DIR / "results", SCRIPT_DIR.parent / "results"):
        if candidate.is_dir():
            return [candidate.resolve()]
    raise EvalError(
        "No results folder found next to this script. Pass --root <results folder>."
    )


def load_skips():
    """Patterns from eval-skip.txt: one substring per line, # starts a comment."""
    path = SCRIPT_DIR / SKIP_FILE
    if not path.is_file():
        return []
    patterns = []
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        text = line.strip()
        if text and not text.startswith("#"):
            patterns.append(text.lower())
    return patterns


def apply_skips(runs, patterns):
    """Mark runs the owner wants left alone. Matched against path and prompt."""
    for run in runs:
        haystack = run.name.lower()
        if run.has_prompt:
            haystack += "\n" + run.prompt.lower()
        for pattern in patterns:
            if pattern in haystack:
                run.skip_pattern = pattern
                break
    return runs


def partition(runs):
    """Split runs into what can be picked, what is done, what cannot grade, what is deferred."""
    pickable, tested, blocked, skipped = [], [], [], []
    for run in runs:
        if run.tested:
            tested.append(run)
        elif run.skip_pattern:
            skipped.append(run)
        elif run.has_prompt:
            pickable.append(run)
        else:
            blocked.append(run)
    return pickable, tested, blocked, skipped


def describe(run):
    fresh = collect_models(run)
    preview = short(run.prompt, 58) if run.has_prompt else "(no prompt.txt)"
    return "%-46s %2d models  \"%s\"" % (run.name, len(fresh), preview)


def cmd_list(runs, show_all):
    pickable, tested, blocked, skipped = partition(runs)
    print("Results runs under:")
    roots = sorted({str(run.root) for run in runs})
    for root in roots:
        print("  %s" % root)

    if pickable:
        print("\nUntested runs - pick one by number:")
        for number, run in enumerate(pickable, start=1):
            print("  %2d. %s" % (number, describe(run)))
    else:
        print("\nNothing left to grade: every run with a prompt.txt is already tested.")

    if blocked:
        print("\nCannot grade - no prompt.txt (%d):" % len(blocked))
        for run in blocked:
            print("      %s" % describe(run))
        print("      Mark them ungradable so they stop appearing:  --mark-ungradable")

    if skipped:
        print("\nDeferred - matched a line in %s (%d):" % (SKIP_FILE, len(skipped)))
        for run in skipped:
            print("      %s  [skip pattern: %s]" % (describe(run), run.skip_pattern))
        print("      Edit %s to grade them." % SKIP_FILE)

    if tested:
        print("\nAlready tested (hidden from the picker): %d" % len(tested))
        if show_all:
            for run in tested:
                grades = summarise_grades(run.grade_path)
                print("      %s  %s" % (run.name, grades))

    print("\nNext:  evaluate-results.py <number>   then let the grader read eval-input.md")
    return 0


def summarise_grades(path):
    try:
        with path.open("r", encoding="utf-8-sig", newline="") as handle:
            rows = list(csv.DictReader(handle))
    except OSError:
        return "grades unreadable"
    scored = [to_int(row.get("score")) for row in rows]
    scored = [value for value in scored if value is not None]
    if not scored:
        return "%d models, no scores" % len(rows)
    return "%d models, average %.1f" % (len(rows), sum(scored) / len(scored))


def resolve_run(runs, args):
    if args.run:
        folder = Path(args.run).expanduser()
        if not folder.is_dir():
            raise EvalError("Run folder not found: %s" % folder)
        for run in runs:
            if run.folder.resolve() == folder.resolve():
                return run
        root = folder.parent
        while root.parent != root and not (root / "results").is_dir():
            root = root.parent
        return Run(folder.resolve(), root if root.is_dir() else folder.parent.resolve())

    if args.number is None:
        raise EvalError("Pick a number from the list, or pass --run <folder>.")
    pickable, _tested, _blocked, _skipped = partition(runs)
    if not pickable:
        raise EvalError("Nothing left to grade.")
    if args.number < 1 or args.number > len(pickable):
        raise EvalError(
            "Pick a number between 1 and %d; %d is not in the list."
            % (len(pickable), args.number)
        )
    return pickable[args.number - 1]


def interactive_pick(runs):
    pickable, tested, blocked, skipped = partition(runs)
    if not pickable:
        print("Nothing left to grade.")
        if blocked:
            print("%d run(s) have no prompt.txt: --mark-ungradable to retire them." % len(blocked))
        return None
    print("Untested runs:")
    for number, run in enumerate(pickable, start=1):
        print("  %2d. %s" % (number, describe(run)))
    if blocked:
        print("  (%d more have no prompt.txt and are not listed - see --mark-ungradable)" % len(blocked))
    if skipped:
        print("  (%d deferred by %s and not listed)" % (len(skipped), SKIP_FILE))
    sys.stdout.write("\nNumber to grade (blank cancels): ")
    sys.stdout.flush()
    answer = sys.stdin.readline()
    if not answer.strip():
        print("Cancelled.")
        return None
    try:
        choice = int(answer.strip())
    except ValueError:
        raise EvalError("'%s' is not a number." % answer.strip())
    if choice < 1 or choice > len(pickable):
        raise EvalError("Pick a number between 1 and %d." % len(pickable))
    return pickable[choice - 1]


def write_ungradable(run, dry_run=False):
    """Retire a run that cannot be graded, so the picker stops offering it."""
    models = collect_models(run)
    if not models:
        raise EvalError("No models found in %s; cannot mark it." % run.folder)
    rows = [
        {
            "model": entry["model"],
            "score": "",
            "verdict": "ungradable",
            "reason": "prompt.txt missing - nothing to grade against",
        }
        for entry in models
    ]
    if not dry_run:
        write_grades(run, rows)
    return len(rows)


def write_grades(run, rows):
    tmp = run.grade_path.with_suffix(".csv.tmp")
    with tmp.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=GRADE_COLUMNS, lineterminator="\n")
        writer.writeheader()
        for row in rows:
            writer.writerow({key: row.get(key, "") for key in GRADE_COLUMNS})
    tmp.replace(run.grade_path)


def verdict_for(score):
    """Verdict implied by a score the owner types during review."""
    if score >= 90:
        return "correct"
    if score >= 60:
        return "partial"
    return "incorrect"


def ordered_for_pack(run, models, blind):
    """Blind order: labels only, shuffled so list order cannot leak identity."""
    if not blind:
        return [(entry["model"], entry) for entry in models]
    seed = sum(ord(char) for char in run.run_id) + len(models)
    shuffled = list(models)
    random.Random(seed).shuffle(shuffled)
    return [("Model %02d" % (position + 1), entry)
            for position, entry in enumerate(shuffled)]


def write_key(run, ordered):
    """Blind label -> real model. The grader must not open this while scoring."""
    path = run.folder / KEY_FILE
    with path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.writer(handle, lineterminator="\n")
        writer.writerow(["blind", "model", "status", "eval_rate", "file"])
        for label, entry in ordered:
            writer.writerow([label, entry["model"], entry["status"],
                             entry["eval_rate"], entry["file"] or ""])
    return path


def read_key(run):
    path = run.folder / KEY_FILE
    if not path.is_file():
        return {}
    with path.open("r", encoding="utf-8-sig", newline="") as handle:
        return {row["blind"]: row["model"] for row in csv.DictReader(handle)
                if row.get("blind") and row.get("model")}


def build_pack(run, models, ordered, max_chars, keep_thinking, blind):
    prompt = run.prompt
    usable = [entry for _label, entry in ordered
              if entry["response"] or entry["thinking"]]
    silent = [entry for _label, entry in ordered
              if not (entry["response"] or entry["thinking"])]
    label_of = {entry["position"]: label for label, entry in ordered}

    lines = []
    lines.append("# Evaluation input - %s" % run.name)
    lines.append("")
    lines.append("Prepared %s by evaluate-results.py." % datetime.now().isoformat(timespec="seconds"))
    lines.append("")
    lines.append("- Run folder: `%s`" % run.folder)
    lines.append("- Prompt file: `%s`" % run.prompt_path)
    template_meta = template_store.snapshot_metadata(run.folder)
    if template_meta.get("template_key"):
        lines.append(
            "- Template snapshot: `%s` (canonical key `%s`, version %s)"
            % (TEMPLATE_FILE, template_meta.get("template_key"),
               template_meta.get("template_version") or "?")
        )
    lines.append("- Models listed: %d (%d with output, %d without)" % (len(models), len(usable), len(silent)))
    lines.append("- Scores go to `%s` and the report to `%s`." % (GRADE_FILE, REPORT_FILE))
    lines.append("")
    lines.append("## Prompt (verbatim)")
    lines.append("")
    lines.append("```text")
    lines.append(prompt)
    lines.append("```")
    lines.append("")
    lines.append("## How to grade this run")
    lines.append("")
    lines.append("Read `%s` in this folder as the fixed scoring standard. Do not modify it." % TEMPLATE_FILE)
    lines.append("Then score every model below 0-100 for correctness against its reference and rubric:")
    lines.append("")
    lines.append("| verdict | when |")
    lines.append("|---|---|")
    lines.append("| correct | answers the prompt fully and accurately |")
    lines.append("| partial | right direction, but incomplete, vague or with a real error |")
    lines.append("| incorrect | wrong, off-topic, refuses, or fails the task |")
    lines.append("| ungradable | no usable output, or the model errored |")
    lines.append("")
    lines.append("Write `%s` with the columns: %s." % (GRADE_FILE, ", ".join(GRADE_COLUMNS)))
    lines.append("Then run: `evaluate-results.py --run <this folder> --check --report`")
    lines.append("")
    lines.append("Notes for the grader:")
    lines.append("")
    lines.append("- A short answer can be right: a 23-byte `--- response --- 42` scores full marks.")
    lines.append("- Judge the answer, not the length, the speed or the model size.")
    lines.append("- An empty thinking section is not a failure; the response is what counts.")
    lines.append("")

    lines.append("## Model outputs (%d)" % len(models))
    for label, entry in ordered:
        header = "### %s" % label
        facts = ["status=%s" % entry["status"]]
        if entry["response"]:
            facts.append("words=%d" % len(entry["response"].split()))
        if not blind:
            if entry["eval_rate"]:
                facts.append("eval_rate=%s" % entry["eval_rate"])
            if entry["file"]:
                facts.append("file=%s" % entry["file"])
        if entry["notes"]:
            facts.append("notes=%s" % short(entry["notes"], 90))
        lines.append("")
        lines.append("---")
        lines.append("")
        lines.append(header)
        lines.append("`%s`" % ", ".join(facts))
        lines.append("")

        response = entry["response"]
        if response:
            clipped = response if max_chars <= 0 else response[:max_chars]
            if clipped != response:
                clipped += "\n[... truncated; full text in the file]"
            lines.append("```text")
            lines.append(clipped)
            lines.append("```")
        else:
            lines.append("(no response section in the file)")

        if keep_thinking and entry["thinking"]:
            thinking = entry["thinking"] if max_chars <= 0 else entry["thinking"][:max_chars]
            lines.append("")
            lines.append("<details><summary>thinking</summary>")
            lines.append("")
            lines.append("```text")
            lines.append(thinking)
            lines.append("```")
            lines.append("")
            lines.append("</details>")

    if silent:
        lines.append("")
        lines.append("## Models with no output at all (%d)" % len(silent))
        for entry in silent:
            lines.append(
                "- %s - status=%s%s"
                % (
                    label_of[entry["position"]],
                    entry["status"],
                    (", notes=" + short(entry["notes"], 90)) if entry["notes"] else "",
                )
            )
        lines.append("")
        lines.append("Score these `ungradable` unless the status explains a recoverable answer.")

    lines.append("")
    return "\n".join(lines)


def cmd_prepare(run, args):
    if run.skip_pattern and not args.force:
        raise EvalError(
            "%s is deferred: %s matches '%s'. Remove that line to grade it, or pass --force."
            % (run.folder, SKIP_FILE, run.skip_pattern))
    if run.tested and not args.force:
        raise EvalError(
            "%s is already tested (%s exists). Use --force to prepare it again."
            % (run.folder, GRADE_FILE)
        )
    if not run.has_prompt:
        if args.dry_run:
            print("Would mark %s ungradable (no prompt.txt); models: %d"
                  % (run.folder, len(collect_models(run))))
            return 0
        count = write_ungradable(run)
        print("%s has no %s, so it cannot be graded." % (run.folder, PROMPT_FILE))
        print("Marked all %d models ungradable in %s." % (count, run.grade_path))
        print("It will not be offered by the picker again.")
        return 0

    blind = not args.show_names
    models = collect_models(run)
    ordered = ordered_for_pack(run, models, blind)
    target = run.folder / PACK_FILE
    if target.exists() and not args.force:
        raise EvalError("%s already exists. Use --force to overwrite it." % target)
    try:
        snapshot = template_store.copy_template_snapshot(
            run.folder, prompt=run.prompt, dry_run=args.dry_run
        )
    except template_store.TemplateError as exc:
        raise EvalError(str(exc)) from exc
    pack = build_pack(run, models, ordered, args.max_chars, args.keep_thinking, blind)
    if args.dry_run:
        print("Would write %s (%d characters)." % (target, len(pack)))
        print("Template : would copy canonical %s snapshot from Chief" % TEMPLATE_FILE)
        return 0
    target.write_text(pack, encoding="utf-8", newline="\n")
    key_path = write_key(run, ordered) if blind else None
    print("Run      : %s" % run.folder)
    print("Prompt   : %s" % short(run.prompt, 70))
    print("Models   : %d (%d with output)" % (len(models), sum(1 for m in models if m["response"])))
    print("Pack     : %s" % target)
    if snapshot.get("key"):
        print("Template : %s (%s v%s)" % (run.folder / TEMPLATE_FILE,
                                          snapshot["key"],
                                          snapshot.get("meta", {}).get("template_version", "?")))
    if key_path:
        print("Key      : %s" % key_path)
        print("Blind    : names, sizes and speeds are hidden and the order is shuffled.")
        print("           The grader must not open the key until the grades are written.")
    print("")
    print("Next: ask the grader to read the pack and eval-template.md and write %s." % PROPOSAL_FILE)
    print("Then review one model at a time:  evaluate-results.py --run \"%s\" --review" % run.folder)
    return 0


def read_grades(run):
    if not run.grade_path.is_file():
        raise EvalError("No %s in %s" % (GRADE_FILE, run.folder))
    with run.grade_path.open("r", encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def cmd_check(run):
    rows = read_grades(run)
    problems = []
    if not rows:
        problems.append("the file has a header but no rows")
    missing = [c for c in GRADE_COLUMNS if c not in (rows[0].keys() if rows else [])]
    if missing:
        problems.append("missing column(s): %s" % ", ".join(missing))

    known = {normalise_model(entry["model"]) for entry in collect_models(run)}
    seen = set()
    for number, row in enumerate(rows, start=2):
        model = (row.get("model") or "").strip()
        verdict = (row.get("verdict") or "").strip().lower()
        score = (row.get("score") or "").strip()
        if not model:
            problems.append("row %d: empty model" % number)
            continue
        key = normalise_model(model)
        if key in seen:
            problems.append("row %d: %s listed twice" % (number, model))
        seen.add(key)
        if known and key not in known:
            problems.append("row %d: %s is not in the run folder" % (number, model))
        if verdict not in VERDICTS:
            problems.append("row %d: verdict '%s' is not one of %s"
                            % (number, verdict, ", ".join(VERDICTS)))
        elif verdict in TESTED_VERDICTS:
            value = to_int(score)
            if value is None:
                problems.append("row %d: %s needs a whole-number score" % (number, model))
            elif not 0 <= value <= 100:
                problems.append("row %d: %s score %d is outside 0-100" % (number, model, value))
        elif score:
            problems.append("row %d: %s is ungradable but has score %s" % (number, model, score))
        if not (row.get("reason") or "").strip():
            problems.append("row %d: %s has no reason" % (number, model))

    for key in sorted(known - seen):
        problems.append("missing from grades: %s" % key)

    if problems:
        print("Problems in %s:" % run.grade_path)
        for problem in problems:
            print("  - %s" % problem)
        return 1
    print("%s looks valid: %d rows, all models covered." % (run.grade_path, len(rows)))
    return 0


def cmd_report(run):
    rows = read_grades(run)
    scored = []
    ungradable = 0
    for row in rows:
        verdict = (row.get("verdict") or "").strip().lower()
        score = to_int(row.get("score"))
        if verdict == "ungradable" or score is None:
            ungradable += 1
            continue
        scored.append((score, row))

    scored.sort(key=lambda pair: (-pair[0], (pair[1].get("model") or "").lower()))
    counts = {}
    for _score, row in scored:
        verdict = (row.get("verdict") or "").strip().lower()
        counts[verdict] = counts.get(verdict, 0) + 1

    average = sum(score for score, _row in scored) / len(scored) if scored else 0.0

    lines = ["# Evaluation report - %s" % run.name, ""]
    lines.append("Generated %s by evaluate-results.py."
                 % datetime.now().isoformat(timespec="seconds"))
    lines.append("")
    lines.append("- Run folder: `%s`" % run.folder)
    if run.has_prompt:
        lines.append("- Prompt: %s" % short(run.prompt, 160))
    template_meta = template_store.snapshot_metadata(run.folder)
    if template_meta.get("template_key"):
        lines.append(
            "- Template snapshot: `%s` (canonical key `%s`, version %s)"
            % (TEMPLATE_FILE, template_meta.get("template_key"),
               template_meta.get("template_version") or "?")
        )
    lines.append("- Graded: %d, ungradable: %d" % (len(scored), ungradable))
    if scored:
        lines.append("- Average score: %.1f" % average)
        lines.append("- Verdicts: " + ", ".join("%s %d" % (k, counts[k]) for k in sorted(counts)))
    lines.append("")
    lines.append("## Ranking")
    lines.append("")
    lines.append("| # | model | score | verdict | reason |")
    lines.append("|---|---|---|---|---|")
    for rank, (score, row) in enumerate(scored, start=1):
        reason = (row.get("reason") or "").replace("|", "/").strip()
        lines.append("| %d | %s | %d | %s | %s |"
                     % (rank, row.get("model", ""), score,
                        (row.get("verdict") or "").strip(), reason))

    if ungradable:
        lines.append("")
        lines.append("## Ungradable")
        lines.append("")
        for row in rows:
            if (row.get("verdict") or "").strip().lower() == "ungradable":
                reason = (row.get("reason") or "").replace("|", "/").strip()
                lines.append("- %s - %s" % (row.get("model", ""), reason))

    lines.append("")
    target = run.folder / REPORT_FILE
    target.write_text("\n".join(lines), encoding="utf-8", newline="\n")
    print("Wrote %s" % target)
    if scored:
        print("Graded %d, ungradable %d, average %.1f" % (len(scored), ungradable, average))
        best = scored[0]
        worst = scored[-1]
        print("Best : %s (%d)" % (best[1].get("model", ""), best[0]))
        print("Worst: %s (%d)" % (worst[1].get("model", ""), worst[0]))
    else:
        print("No scored rows yet.")
    return 0


def cmd_mark_ungradable(runs, args):
    _pickable, _tested, blocked, _skipped = partition(runs)
    if not blocked:
        print("Every run either has a prompt.txt or is already marked.")
        return 0
    for run in blocked:
        if args.dry_run:
            print("Would mark %s ungradable (%d models)."
                  % (run.name, len(collect_models(run))))
            continue
        count = write_ungradable(run)
        print("Marked %s ungradable (%d models)." % (run.name, count))
    print("These runs will not be offered again.")
    return 0


def cmd_review(run, args):
    """Step through one model at a time, accepting or overriding each proposal."""
    if not sys.stdin.isatty():
        raise EvalError("--review needs an interactive terminal.")
    key = read_key(run)
    if not key:
        raise EvalError(
            "No %s in %s. Prepare the run without --show-names first; reviewing by name "
            "is not supported." % (KEY_FILE, run.folder))
    proposal_path = run.folder / PROPOSAL_FILE
    if not proposal_path.is_file():
        raise EvalError("No %s. The grader writes proposals before a review." % PROPOSAL_FILE)
    with proposal_path.open("r", encoding="utf-8-sig", newline="") as handle:
        proposals = list(csv.DictReader(handle))
    if not proposals:
        raise EvalError("%s has no rows." % proposal_path)

    collected = collect_models(run)
    models = {entry["model"]: entry for entry in collected}
    order = [entry["model"] for entry in collected]

    existing = {}
    if run.grade_path.is_file():
        for row in read_grades(run):
            existing[(row.get("model") or "").strip()] = row

    total = len(proposals)
    done = sum(1 for row in proposals
               if key.get((row.get("blind") or "").strip()) in existing)
    print("Review   : %s" % run.folder)
    print("Progress : %d of %d already graded" % (done, total))

    accepted = overridden = skipped = 0
    for position, row in enumerate(proposals, start=1):
        label = (row.get("blind") or "").strip()
        model = key.get(label)
        if not model:
            print("\nSkipping %r: not in %s." % (label, KEY_FILE))
            continue
        if model in existing:
            continue

        entry = models.get(model, {})
        answer = entry.get("response") or entry.get("thinking") or ""
        shown = answer if args.show_chars <= 0 else answer[: args.show_chars]
        print("\n" + "=" * 72)
        print("%s    [%d of %d]" % (label, position, total))
        print("-" * 72)
        print(shown if shown.strip() else "(no output)")
        print("-" * 72)
        print("proposed : score=%s  verdict=%s"
              % (row.get("score") or "-", row.get("verdict") or "-"))
        print("reason   : %s" % (row.get("reason") or "-"))
        sys.stdout.write("\n[Enter] accept   [0-100] override score   [s] skip   [q] quit: ")
        sys.stdout.flush()

        typed = sys.stdin.readline()
        if not typed:
            print("\nInput closed; progress saved.")
            break
        choice = typed.strip().lower()
        if choice == "q":
            print("Stopped; progress saved.")
            break
        if choice == "s":
            skipped += 1
            continue

        score = row.get("score") or ""
        verdict = (row.get("verdict") or "").strip().lower()
        if choice:
            value = to_int(choice)
            if value is None or not 0 <= value <= 100:
                print("Not a whole number 0-100; skipped and nothing saved.")
                skipped += 1
                continue
            score = str(value)
            verdict = verdict_for(value)
            overridden += 1
        else:
            accepted += 1

        existing[model] = {
            "model": model,
            "score": score,
            "verdict": verdict,
            "reason": (row.get("reason") or "").strip(),
        }
        write_grades(run, [existing[name] for name in order if name in existing])
        print("saved %d of %d" % (len(existing), total))

    left = total - len(existing)
    print("\n" + "-" * 72)
    print("accepted %d, overridden %d, skipped %d, remaining %d"
          % (accepted, overridden, skipped, left))
    if left:
        print("Run --review again to continue, or --check when the folder is complete.")
    else:
        print("Complete. Next:  --check --report")
    return 0


def csv_rows(path):
    if not path.is_file():
        return []
    with path.open("r", encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle))


def ago(seconds):
    seconds = max(0.0, seconds)
    if seconds < 90:
        return "%ds" % int(seconds)
    if seconds < 5400:
        return "%dm" % int(seconds // 60)
    return "%.1fh" % (seconds / 3600)


def display_name(run, width=44):
    name = run.name
    if len(name) <= width:
        return name
    return "..." + name[-(width - 3):]


def progress_of(run):
    """How far this folder has got, from the files on disk alone."""
    total = len(collect_models(run))
    proposed = len(csv_rows(run.folder / PROPOSAL_FILE))
    grade_rows = csv_rows(run.grade_path)
    graded = len(grade_rows)
    remaining = max(0, total - graded)
    verdicts = {(row.get("verdict") or "").strip().lower() for row in grade_rows}
    stamps = [path.stat().st_mtime for path in (
        run.grade_path,
        run.folder / PROPOSAL_FILE,
        run.folder / PACK_FILE,
        run.folder / KEY_FILE,
    ) if path.is_file()]
    last = max(stamps) if stamps else None

    if graded and verdicts == {"ungradable"}:
        state = "ungradable"
    elif not run.has_prompt and not graded:
        state = "ungradable (no prompt)"
    elif total and graded >= total:
        state = "complete"
    elif graded:
        state = "review in progress"
    elif proposed:
        state = "ready to review"
    else:
        state = "awaiting proposals"
    return {
        "total": total,
        "proposed": proposed,
        "graded": graded,
        "remaining": remaining,
        "last": last,
        "state": state,
    }


def describe_progress(run, info, now):
    changed = "never" if info["last"] is None else ago(now - info["last"]) + " ago"
    return ("%-44s graded %d/%d  proposed %2d  left %2d  last change %-8s %s"
            % (display_name(run), info["graded"], info["total"], info["proposed"],
               info["remaining"], changed, info["state"]))


def cmd_status(runs, args):
    if args.run or args.number is not None:
        selected = [resolve_run(runs, args)]
    else:
        selected = [run for run in runs
                    if run.has_prompt or run.tested or (run.folder / PACK_FILE).is_file()]
    if not selected:
        print("No runs found.")
        return 0
    now = time.time()
    for run in selected:
        if run.skip_pattern and not run.tested:
            print("%-44s deferred (skip pattern: %s)" % (display_name(run), run.skip_pattern))
            continue
        print(describe_progress(run, progress_of(run), now))
    return 0


def cmd_watch(runs, args):
    """Heartbeat, so a long grading pass never looks frozen."""
    interval = max(5, args.watch or 30)
    if args.run or args.number is not None:
        selected = [resolve_run(runs, args)]
    else:
        selected = [run for run in runs if (run.has_prompt or run.tested) and not run.skip_pattern]

    print("Watching %d run(s) every %ds. Ctrl-C to stop." % (len(selected), interval))
    try:
        while True:
            now = time.time()
            stamp = datetime.now().strftime("%H:%M:%S")
            active = []
            for run in selected:
                info = progress_of(run)
                if info["state"] in ("complete", "ungradable (no prompt)"):
                    continue
                active.append(run)
                print("[%s] %s" % (stamp, describe_progress(run, info, now)), flush=True)
            if not active:
                print("[%s] Nothing left to watch: every selected run is finished."
                      % stamp, flush=True)
                return 0
            time.sleep(interval)
    except KeyboardInterrupt:
        print("\nStopped watching.")
        return 0


def cmd_accept_all(run):
    """Accept every proposal exactly as written, without stepping through them."""
    key = read_key(run)
    if not key:
        raise EvalError("No %s in %s." % (KEY_FILE, run.folder))
    proposals = csv_rows(run.folder / PROPOSAL_FILE)
    if not proposals:
        raise EvalError("No %s to accept." % PROPOSAL_FILE)

    order = [entry["model"] for entry in collect_models(run)]
    existing = {}
    if run.grade_path.is_file():
        for row in read_grades(run):
            existing[(row.get("model") or "").strip()] = row

    added = 0
    for row in proposals:
        model = key.get((row.get("blind") or "").strip())
        if not model or model in existing:
            continue
        existing[model] = {
            "model": model,
            "score": row.get("score") or "",
            "verdict": (row.get("verdict") or "").strip().lower(),
            "reason": (row.get("reason") or "").strip(),
        }
        added += 1

    write_grades(run, [existing[name] for name in order if name in existing])
    print("Accepted %d proposal(s); %d of %d graded."
          % (added, len(existing), len(order)))
    return 0


def build_parser():
    parser = argparse.ArgumentParser(
        prog="evaluate-results.py",
        description="Pick an untested Ollama run, prepare it for grading, and report grades.",
    )
    parser.add_argument("number", nargs="?", type=int,
                        help="number from the untested list to prepare")
    parser.add_argument("--root", action="append", metavar="PATH",
                        help="results folder to scan (repeatable; default: next to this script)")
    parser.add_argument("--run", metavar="PATH", help="run folder to act on directly")
    parser.add_argument("--all", action="store_true", help="also list runs already tested")
    parser.add_argument("--mark-ungradable", action="store_true",
                        help="retire runs that have no prompt.txt")
    parser.add_argument("--report", action="store_true", help="write eval-report.md from the grades")
    parser.add_argument("--check", action="store_true", help="validate eval-grades.csv")
    parser.add_argument("--review", action="store_true",
                        help="step through proposals one model at a time")
    parser.add_argument("--status", action="store_true",
                        help="show grading progress and exit")
    parser.add_argument("--watch", nargs="?", const=30, type=int, metavar="SECONDS",
                        help="repeat the progress line every SECONDS (default 30) until done")
    parser.add_argument("--accept-all", action="store_true",
                        help="accept every proposal without prompting")
    parser.add_argument("--show-names", action="store_true",
                        help="keep model names in the pack (blind by default)")
    parser.add_argument("--show-chars", type=int, default=400, metavar="N",
                        help="answer preview length during --review (0 = all; default 400)")
    parser.add_argument("--max-chars", type=int, default=1200, metavar="N",
                        help="clip each answer in the pack (0 = no limit; default 1200)")
    parser.add_argument("--keep-thinking", action="store_true",
                        help="include thinking text in the pack")
    parser.add_argument("--force", action="store_true", help="overwrite an existing pack")
    parser.add_argument("--dry-run", action="store_true", help="report what would change")
    return parser


def main(argv=None):
    parser = build_parser()
    args = parser.parse_args(argv)

    if args.report and args.check:
        pass  # check first, then report
    if args.mark_ungradable and (args.number is not None or args.run):
        parser.error("--mark-ungradable works on every run; drop the number / --run.")

    try:
        roots = [Path(item).expanduser().resolve() for item in args.root] if args.root else default_roots()
        runs = discover(roots)
        apply_skips(runs, load_skips())

        if args.mark_ungradable:
            return cmd_mark_ungradable(runs, args)

        if args.review:
            return cmd_review(resolve_run(runs, args), args)

        if args.watch is not None:
            return cmd_watch(runs, args)

        if args.accept_all:
            return cmd_accept_all(resolve_run(runs, args))

        if args.status:
            return cmd_status(runs, args)

        if args.check or args.report:
            run = resolve_run(runs, args)
            code = 0
            if args.check:
                code = cmd_check(run)
            if args.report:
                if code == 0:
                    cmd_report(run)
                else:
                    print("Report not written: fix the problems above first.")
            return code

        if args.number is not None or args.run:
            return cmd_prepare(resolve_run(runs, args), args)

        if args.all:
            return cmd_list(runs, True)

        if not sys.stdin.isatty():
            return cmd_list(runs, False)

        run = interactive_pick(runs)
        if run is None:
            return 0
        return cmd_prepare(run, args)

    except EvalError as problem:
        print("evaluate-results: %s" % problem, file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        print("\nCancelled.", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
