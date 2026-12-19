#!/usr/bin/env python3
"""Build a spreadsheet of what models and prompts have been tested so far.

Writes catalogs/tested-matrix.csv beside this script by default (--out overrides).

Scans every graded run folder under an ai-results / results tree, works out which prompt
each run used, and writes one CSV with a row per model and a column per prompt:

    <model>, <prompt1>, <prompt2>, ..., runs, prompts, avg

Cell values:
    a number   - that model's average score on that prompt across every run it appears in
    tested     - the model ran on that prompt but produced no scored answer (ungradable, or a
                 run that was never graded, such as the deferred gforth runs)
    (blank)    - the model was never tested on that prompt

Prompt columns are short labels derived from prompt.txt; the matching is printed on each run.
Runs without a prompt.txt land in an 'unknown-prompt' column rather than being dropped.

Portable note: the default --root is the `results` folder beside this script. On a machine
where grading happens elsewhere, do not rebuild the bundled snapshot from ungraded local
results - hand that tree to the grader, and copy the refreshed catalogs/tested-matrix.csv
back from the main machine after grading. A tree with no eval-grades.csv is refused.

Usage:
    python3 update-test.py
    python3 update-test.py --dry-run
    python3 update-test.py --root C:\\path\\to\\ai-results --out C:\\path\\matrix.csv

Launchers: update-test.bat / .sh / .mac
"""
import argparse
import csv
import re
import sys
from collections import defaultdict
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_ROOT = SCRIPT_DIR / "results"
DEFAULT_OUT = SCRIPT_DIR / "catalogs" / "tested-matrix.csv"

# Column order: the well-known prompts first, anything else after, then unknown.
KNOWN_ORDER = ["17+25", "200w-caching", "reboot-plan", "hypervisors",
               "gforth-c89", "gforth-6502"]


def prompt_label(text):
    """Short, stable column label from prompt.txt text."""
    t = " ".join((text or "").lower().split())
    if not t:
        return "unknown-prompt"
    if "17 + 25" in t:
        return "17+25"
    if "200 words" in t and "cach" in t:
        return "200w-caching"
    if "reboot" in t:
        return "reboot-plan"
    if "hypervisor" in t:
        return "hypervisors"
    if "c89" in t and "gforth" in t:
        return "gforth-c89"
    if "6502" in t:
        return "gforth-6502"
    words = re.findall(r"[a-z0-9]+", t)[:4]
    return "-".join(words) or "other"


def run_models(folder):
    """(model, score_or_None) from eval-grades.csv, else model names from the run's metrics csv."""
    grades = folder / "eval-grades.csv"
    if grades.is_file():
        out = []
        with grades.open(encoding="utf-8-sig", newline="") as handle:
            for row in csv.DictReader(handle):
                model = (row.get("model") or "").strip()
                if not model:
                    continue
                value = (row.get("score") or "").strip()
                verdict = (row.get("verdict") or "").strip().lower()
                score = None
                if verdict != "ungradable" and value:
                    try:
                        score = int(value)
                    except ValueError:
                        score = None
                out.append((model, score))
        return out
    # no grades yet (e.g. the deferred gforth runs): read the runner's metrics spreadsheet
    sibling = folder.parent / (folder.name[:-len("-outputs")] + ".csv")
    if sibling.is_file():
        out = []
        with sibling.open(encoding="utf-8-sig", newline="") as handle:
            for row in csv.DictReader(handle):
                model = (row.get("model") or "").strip()
                if model:
                    out.append((model, None))
        return out
    # last resort: numbered output files
    out = []
    for path in sorted(folder.glob("*.txt")):
        match = re.match(r"^\d+-(.+)\.txt$", path.name, re.IGNORECASE)
        if path.name.lower() != "prompt.txt" and match:
            out.append((match.group(1).replace("_", ":"), None))
    return out


def main(argv=None):
    parser = argparse.ArgumentParser(
        prog="update-test.py",
        description="Build the model x prompt tested-so-far spreadsheet.")
    parser.add_argument("--root", default=str(DEFAULT_ROOT),
                        help="ai-results folder to scan (default: %s)" % DEFAULT_ROOT)
    parser.add_argument("--out", default=str(DEFAULT_OUT),
                        help="spreadsheet to write (default: %s)" % DEFAULT_OUT)
    parser.add_argument("--dry-run", action="store_true", help="report only; write nothing")
    args = parser.parse_args(argv)

    root = Path(args.root).expanduser()
    out = Path(args.out).expanduser()
    if not root.is_dir():
        print("update-test: ai-results folder not found: %s\n"
              "  On the main machine run update-test.bat against the results worktree, or pass --root.\n"
              "  On a portable machine make-tests reads the bundled catalogs/tested-matrix.csv instead."
              % root, file=sys.stderr)
        return 1
    if not any(root.rglob("eval-grades.csv")):
        print("update-test: no graded runs (eval-grades.csv) found under %s\n"
              "  Refusing to overwrite the tested-matrix.csv snapshot from ungraded local results.\n"
              "  Run make-tests with the bundled matrix on this machine; grading and update-test happen on the main machine."
              % root, file=sys.stderr)
        return 1

    cells = defaultdict(lambda: {"scores": [], "tested": 0})
    model_runs = defaultdict(set)
    labels_seen = set()
    runs = 0

    for folder in sorted(p for p in root.rglob("*-outputs") if p.is_dir()):
        runs += 1
        prompt_path = folder / "prompt.txt"
        label = ("unknown-prompt" if not prompt_path.is_file()
                 else prompt_label(prompt_path.read_text(encoding="utf-8", errors="replace")))
        labels_seen.add(label)
        for model, score in run_models(folder):
            cell = cells[(model, label)]
            cell["tested"] += 1
            if score is not None:
                cell["scores"].append(score)
            model_runs[model].add(folder.relative_to(root).as_posix())

    labels = [l for l in KNOWN_ORDER if l in labels_seen] + sorted(labels_seen - set(KNOWN_ORDER))

    models = sorted(model_runs, key=str.lower)
    rows = []
    for model in models:
        row = {"model": model}
        scored_all = []
        tested_prompts = 0
        for label in labels:
            cell = cells.get((model, label))
            if not cell:
                row[label] = ""
                continue
            tested_prompts += 1
            if cell["scores"]:
                avg = sum(cell["scores"]) / len(cell["scores"])
                row[label] = "%.1f" % avg
                scored_all.extend(cell["scores"])
            else:
                row[label] = "tested"
        row["runs"] = len(model_runs[model])
        row["prompts"] = tested_prompts
        row["avg"] = "%.1f" % (sum(scored_all) / len(scored_all)) if scored_all else ""
        rows.append(row)

    header = ["model"] + labels + ["runs", "prompts", "avg"]
    print("runs scanned : %d" % runs)
    print("models       : %d" % len(rows))
    print("prompt cols  : %s" % ", ".join(labels))
    print("legend       : number = average score on that prompt; 'tested' = ran but no scored")
    print("               answer; blank = never tested on that prompt")
    if args.dry_run:
        print("dry run - nothing written")
        return 0

    out.parent.mkdir(parents=True, exist_ok=True)
    with out.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=header, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    print("written      : %s" % out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
