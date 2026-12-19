#!/usr/bin/env python3
"""Append newly graded runs to grading.txt and refresh the ranking.

The ranking at the top of grading.txt is recomputed from every eval-grades.csv, so a model's
average reflects the newest grades. Runs are counted by run folder PATH (machine/task/run-id-outputs), so the same run id
archived on two machines counts as two separate runs - the owner's choice, kept.

Below it, an UPDATE LOG records each run the first time it
is seen. The log is append-only: earlier entries are kept verbatim, so the file shows what was
added and when, and a run that has already been logged is never logged again.

Safe to run after every grading batch:

    python3 update-grades.py            # append new runs, refresh ranking
    python3 update-grades.py --dry-run  # show what would be added, write nothing

The file is the same one remove-low-scoring-models.py reads, so run remove-omits afterwards
to pick up anything newly below the threshold.

Portable note: the defaults are relative to this script - `results/` beside it for --root and
`grading.txt` beside it for --out - so the folder can be copied to another machine. Grading stays
on the main machine; there update-grades is run with the results-worktree paths (the main tests
copy's defaults, or --root / --out explicitly). A tree with no eval-grades.csv is refused, so
ungraded local results can never replace the bundled grading.txt.
"""
import argparse
import csv
import re
import sys
from collections import defaultdict
from datetime import datetime
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
# Local results folder and grading.txt beside this script (portable: no absolute paths).
DEFAULT_ROOT = SCRIPT_DIR / "results"
DEFAULT_OUT = SCRIPT_DIR / "grading.txt"

LOG_MARK = "UPDATE LOG"
ADDED_RE = re.compile(r"^ADDED\s+\S+\s+(\S+)\s+models=")


def read_grades(root):
    files = sorted(root.rglob("eval-grades.csv"))
    per_model = defaultdict(list)
    ungradable = defaultdict(int)
    runs_per_model = defaultdict(set)
    per_run = {}

    for path in files:
        run = path.relative_to(root).as_posix().rsplit("/", 1)[0]
        correct = incorrect = ungradable_rows = 0
        scored = []
        with path.open(encoding="utf-8-sig", newline="") as handle:
            for row in csv.DictReader(handle):
                model = (row.get("model") or "").strip()
                if not model:
                    continue
                runs_per_model[model].add(run)
                value = (row.get("score") or "").strip()
                verdict = (row.get("verdict") or "").strip().lower()
                if verdict == "ungradable" or not value:
                    ungradable[model] += 1
                    ungradable_rows += 1
                    continue
                try:
                    score = int(value)
                except ValueError:
                    ungradable[model] += 1
                    ungradable_rows += 1
                    continue
                per_model[model].append(score)
                scored.append(score)
                if verdict == "correct":
                    correct += 1
                else:
                    incorrect += 1
        avg = (sum(scored) / len(scored)) if scored else 0.0
        per_run[run] = {
            "models": correct + incorrect + ungradable_rows,
            "correct": correct,
            "incorrect": incorrect,
            "ungradable": ungradable_rows,
            "avg": avg,
        }
    return files, per_model, ungradable, runs_per_model, per_run


def rows_from(per_model, ungradable, runs_per_model):
    rows = []
    for model in set(list(per_model) + list(ungradable)):
        values = per_model.get(model, [])
        if values:
            rows.append({"model": model, "avg": sum(values) / len(values),
                         "runs": len(runs_per_model[model]), "scored": len(values),
                         "ungradable": ungradable.get(model, 0),
                         "low": min(values), "high": max(values)})
        else:
            rows.append({"model": model, "avg": None, "runs": len(runs_per_model[model]),
                         "scored": 0, "ungradable": ungradable.get(model, 0),
                         "low": None, "high": None})
    scored = sorted([r for r in rows if r["avg"] is not None],
                    key=lambda r: (r["avg"], r["model"].lower()))
    unscored = sorted([r for r in rows if r["avg"] is None], key=lambda r: r["model"].lower())
    return scored, unscored


def render(scored, unscored, files, total_scored, total_ung, log_lines):
    lines = []
    lines.append("MODEL GRADING SUMMARY - worst to best")
    lines.append("=" * 96)
    lines.append("")
    lines.append("Generated %s by update-grades.py" % datetime.now().strftime("%Y-%m-%d %H:%M"))
    lines.append("Source: %d graded run folders under ai-results/, %d scored answers, %d ungradable rows"
                 % (len(files), total_scored, total_ung))
    lines.append("")
    lines.append("Score is the model's average across every run it appears in, 0-100.")
    lines.append("Rows are counted per run, so a model tested on six machines is averaged over all six.")
    lines.append("Ungradable means the model produced no output or errored; those rows do not affect")
    lines.append("the average. A model can therefore have a high average and many failures.")
    lines.append("")
    lines.append("%-4s %-46s %6s %6s %7s %8s %5s %5s" %
                 ("#", "model", "score", "runs", "answers", "no-answer", "min", "max"))
    lines.append("-" * 96)
    for rank, row in enumerate(scored, start=1):
        lines.append("%-4d %-46s %6.1f %6d %7d %8d %5d %5d"
                     % (rank, row["model"], row["avg"], row["runs"], row["scored"],
                        row["ungradable"], row["low"], row["high"]))

    lines.append("")
    lines.append("-" * 96)
    lines.append("WORST TO BEST - models with at least 3 scored answers (the trustworthy ranking)")
    lines.append("")
    lines.append("%-4s %-46s %6s %6s %7s %8s %5s %5s" %
                 ("#", "model", "score", "runs", "answers", "no-answer", "min", "max"))
    lines.append("-" * 96)
    solid = [r for r in scored if r["scored"] >= 3]
    for rank, row in enumerate(solid, start=1):
        lines.append("%-4d %-46s %6.1f %6d %7d %8d %5d %5d"
                     % (rank, row["model"], row["avg"], row["runs"], row["scored"],
                        row["ungradable"], row["low"], row["high"]))
    lines.append("")
    lines.append("(%d of the %d scored models have 3 or more answers; the rest were tested once or"
                 % (len(solid), len(scored)))
    lines.append(" twice, so their averages are correspondingly noisy.)")

    if unscored:
        lines.append("")
        lines.append("-" * 96)
        lines.append("NO SCORE AT ALL (never produced a usable answer)")
        lines.append("")
        for row in unscored:
            lines.append("%-4s %-46s %10s %6d %7d %8d"
                         % ("-", row["model"], "n/a", row["runs"], row["scored"],
                            row["ungradable"]))

    lines.append("")
    lines.append("-" * 96)
    lines.append("Worst: %s (%.1f)" % (scored[0]["model"], scored[0]["avg"])
                 if scored else "Worst: none")
    lines.append("Best : %s (%.1f)" % (scored[-1]["model"], scored[-1]["avg"])
                 if scored else "Best: none")
    lines.append("")
    lines.append("Caveat: the 200-word and reboot-plan runs were scored on measurable dimensions")
    lines.append("(length, structure, concept coverage) rather than a full read, so this ranking is")
    lines.append("structural quality. See each run's eval-template.md for what was checked.")

    if log_lines:
        lines.append("")
        lines.append("=" * 96)
        lines.append(LOG_MARK)
        lines.append("=" * 96)
        lines.extend(log_lines)

    lines.append("")
    return "\n".join(lines)


def existing_log(text):
    """Return (seen_run_paths, log_lines) from a previous grading.txt."""
    if LOG_MARK not in text:
        return set(), []
    tail = text.split(LOG_MARK, 1)[1]
    tail = tail.lstrip("=\n\r ")
    lines = tail.splitlines()
    # drop the leading "====" rule and separator blank lines
    while lines and (set(lines[0].strip()) <= {"="} or not lines[0].strip()):
        lines = lines[1:]
    while lines and (set(lines[-1].strip()) <= {"="} or not lines[-1].strip()):
        lines = lines[:-1]
    seen = set()
    for line in lines:
        match = ADDED_RE.match(line)
        if match:
            seen.add(match.group(1))
    return seen, lines


def main(argv=None):
    parser = argparse.ArgumentParser(
        prog="update-grades.py",
        description="Append newly graded runs to grading.txt and refresh the ranking.")
    parser.add_argument("--root", default=str(DEFAULT_ROOT),
                        help="ai-results folder to scan (default: %s)" % DEFAULT_ROOT)
    parser.add_argument("--out", default=str(DEFAULT_OUT),
                        help="grading.txt to update (default: %s)" % DEFAULT_OUT)
    parser.add_argument("--dry-run", action="store_true",
                        help="show what would be added; write nothing")
    args = parser.parse_args(argv)

    root = Path(args.root).expanduser()
    out = Path(args.out).expanduser()
    if not root.is_dir():
        print("update-grades: ai-results folder not found: %s\n"
              "  On the main machine run update-grades.bat against the results worktree, or pass --root.\n"
              "  On a portable machine grading stays on the main machine; this copy uses the bundled grading.txt."
              % root, file=sys.stderr)
        return 1

    files, per_model, ungradable, runs_per_model, per_run = read_grades(root)
    if not files:
        print("update-grades: no graded runs (eval-grades.csv) found under %s\n"
              "  Refusing to change grading.txt from ungraded local results; grading stays on the main machine."
              % root, file=sys.stderr)
        return 1

    seen, log_lines = set(), []
    if out.is_file():
        seen, log_lines = existing_log(out.read_text(encoding="utf-8", errors="replace"))

    new_runs = sorted(run for run in per_run if run not in seen)
    stamp = datetime.now().strftime("%Y-%m-%d %H:%M")
    stamp_slug = datetime.now().strftime("%Y%m%d-%H%M")
    added_lines = []
    for run in new_runs:
        stats = per_run[run]
        added_lines.append(
            "ADDED %s %s models=%d correct=%d incorrect=%d ungradable=%d avg=%.1f"
            % (stamp_slug, run, stats["models"], stats["correct"], stats["incorrect"],
               stats["ungradable"], stats["avg"]))

    scored, unscored = rows_from(per_model, ungradable, runs_per_model)
    total_scored = sum(r["scored"] for r in scored)
    total_ung = sum(r["ungradable"] for r in scored + unscored)
    body = render(scored, unscored, files, total_scored, total_ung, log_lines + added_lines)

    print("grading.txt  : %s" % out)
    print("runs found   : %d (%d already logged, %d new)" % (len(per_run), len(seen), len(new_runs)))
    for run in new_runs:
        stats = per_run[run]
        print("  + %-58s %3d models  avg %.1f" % (run[-58:], stats["models"], stats["avg"]))
    print("models       : %d scored, %d unscored" % (len(scored), len(unscored)))

    if args.dry_run:
        print("dry run - nothing written")
        return 0

    if out.is_file() and out.read_text(encoding="utf-8", errors="replace") == body:
        print("grading.txt already up to date")
        return 0

    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(body, encoding="utf-8", newline="\n")
    print("written      : %d new log line(s) appended" % len(added_lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
