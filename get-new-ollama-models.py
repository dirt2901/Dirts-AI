#!/usr/bin/env python3
"""Pick models to install from the size-ranked spreadsheet, within a budget.

Input : ollama-models-by-size.csv (model,weights,size_gb,running_total_gb)
        written by ollama-by-size
Output: models-to-install.txt - one model name per line, smallest first, whose
        combined download size does not exceed the size you pass in.

The selection walks the sheet from the smallest model up and stops at the first
one that would go over the budget, so it fits as many models as possible. The
spreadsheet's own running total is checked against a fresh sum before anything
is written; an inconsistent or non-numeric sheet is refused, never guessed at.

Usage:
    python3 get-new-ollama-models.py 100
    python3 get-new-ollama-models.py 100 --in results/ollama-models-by-size.csv
    python3 get-new-ollama-models.py 250 --out models-to-install.txt

Launchers for each platform:
    get-new-ollama-models.bat / .sh / .mac  <size in GB>
"""
import argparse
import csv
import math
import re
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
BASE_COLUMNS = ["model", "weights", "size_gb"]
TALLY_COLUMN = "running_total_gb"
MLX_RE = re.compile(r'(?:^|[-_.])mlx(?:$|[-_.])', re.IGNORECASE)


def model_type(name):
    """'mlx' for Apple-silicon MLX builds, 'standard' for everything else."""
    return "mlx" if MLX_RE.search(str(name)) else "standard"


class BudgetError(Exception):
    pass


def read_rows(path):
    """[(model, size_gb, model_type, stored_running_total_or_None)]."""
    rows = []
    with path.open(newline="", encoding="utf-8") as handle:
        reader = csv.reader(handle)
        try:
            header = next(reader)
        except StopIteration:
            return rows
        if header[:3] != BASE_COLUMNS:
            raise BudgetError("%s has unexpected columns (%s); expected %s"
                              % (path, ",".join(header), ",".join(BASE_COLUMNS)))
        extra = header[3:]
        if any(column not in ("model_type", TALLY_COLUMN) for column in extra):
            raise BudgetError("%s has unexpected extra columns (%s)"
                              % (path, ",".join(extra)))
        type_index = header.index("model_type") if "model_type" in header else None
        tally_index = header.index(TALLY_COLUMN) if TALLY_COLUMN in header else None
        for line_no, record in enumerate(reader, start=2):
            if not record or not any(cell.strip() for cell in record):
                continue
            if len(record) < 3:
                raise BudgetError("%s line %d has %d fields, expected at least 3"
                                  % (path, line_no, len(record)))
            model, size_text = record[0], record[2]
            try:
                size = float(size_text)
            except ValueError:
                raise BudgetError("%s line %d: size_gb '%s' is not a number"
                                  % (path, line_no, size_text)) from None
            if not math.isfinite(size) or size < 0:
                raise BudgetError("%s line %d: size_gb is not a sensible size (%s)"
                                  % (path, line_no, size_text))
            kind = "standard"
            if type_index is not None and len(record) > type_index and record[type_index].strip():
                kind = record[type_index].strip()
            else:
                kind = model_type(model)
            if kind not in ("mlx", "standard"):
                raise BudgetError("%s line %d: model_type '%s' is not mlx or standard"
                                  % (path, line_no, kind))
            stored = None
            if tally_index is not None and len(record) > tally_index and record[tally_index].strip():
                try:
                    stored = float(record[tally_index])
                except ValueError:
                    raise BudgetError("%s line %d: running total '%s' is not a number"
                                      % (path, line_no, record[tally_index])) from None
            rows.append((model, size, kind, stored))
    return rows


def check_numbers(rows, path):
    """The stored running total must match the rows it claims to summarise."""
    if not rows or rows[0][3] is None:
        return
    running = 0.0
    for line_no, (model, size, kind, stored) in enumerate(rows, start=2):
        running += size
        if stored is None:
            raise BudgetError("%s line %d: running total is empty" % (path, line_no))
        if abs(stored - running) > 0.01:
            raise BudgetError(
                "%s line %d: running total says %.3f but the rows add up to %.3f"
                % (path, line_no, stored, running))


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Pick models from the size-ranked spreadsheet that fit in "
                    "a download budget, and write them to models-to-install.txt.")
    parser.add_argument("size_gb", type=str, metavar="SIZE_GB",
                        help="Download budget in gigabytes, e.g. 100.")
    parser.add_argument("--in", dest="source",
                        default=str(Path("results") / "ollama-models-by-size.csv"),
                        help="input CSV; relative paths resolve next to this "
                             "script (default: %(default)s).")
    parser.add_argument("--out", default="models-to-install.txt",
                        help="output list; relative paths resolve next to this "
                             "script (default: %(default)s).")
    parser.add_argument("--platform", choices=("auto", "windows", "linux", "mac"),
                        default="auto",
                        help="Windows/Linux skip MLX builds; macOS keeps "
                             "everything because the catalog does not mark MLX "
                             "models reliably (default: detect from this machine).")
    args = parser.parse_args(argv)

    try:
        budget = float(args.size_gb)
    except ValueError:
        print("error: SIZE_GB '%s' is not a number" % args.size_gb, file=sys.stderr)
        return 2
    if not math.isfinite(budget) or budget <= 0:
        print("error: SIZE_GB must be a positive number of gigabytes (got %s)"
              % args.size_gb, file=sys.stderr)
        return 2

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out

    if not source.is_file():
        print("error: input spreadsheet not found: %s" % source, file=sys.stderr)
        print("Run ollama-by-size first, or pass --in.", file=sys.stderr)
        return 1
    try:
        rows = read_rows(source)
        check_numbers(rows, source)
    except (BudgetError, OSError) as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    platform = args.platform
    if platform == "auto":
        platform = ("mac" if sys.platform == "darwin"
                    else "windows" if sys.platform.startswith("win")
                    else "linux")
    # MLX builds only run on Apple silicon, so they are noise everywhere else.
    # macOS keeps everything: the catalog does not mark MLX models reliably
    # (phonon and embeddinggemma carry no marker), so filtering there would
    # silently drop exactly the models that need MLX.
    if platform == "mac":
        kept = rows
        rule = "macOS: every model kept"
    else:
        kept = [row for row in rows if row[2] != "mlx"]
        rule = "%s: MLX builds ignored" % platform.capitalize()
    dropped = len(rows) - len(kept)
    rows = kept

    # Trust the sizes, not the order: sort again and drop repeated names.
    rows.sort(key=lambda row: (row[1], row[0].lower()))
    seen = set()
    unique = []
    for model, size, kind, stored in rows:
        if model in seen:
            continue
        seen.add(model)
        unique.append((model, size))

    chosen = []
    total = 0.0
    for model, size in unique:
        if total + size > budget + 1e-9:
            break
        chosen.append((model, size))
        total += size

    # The promise is "without going over"; verify it rather than assume it.
    if total > budget + 1e-9:
        print("error: internal check failed: selected %.3f GB over a %.3f GB budget"
              % (total, budget), file=sys.stderr)
        return 1

    try:
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", encoding="utf-8", newline="\n") as handle:
            for model, size in chosen:
                handle.write(model + "\n")
    except OSError as exc:
        print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
        return 1

    print("Platform        : %s (%s, %d models ignored)" % (platform, rule, dropped))
    print("Budget          : %.1f GB" % budget)
    print("Models selected : %d of %d available" % (len(chosen), len(unique)))
    print("Total size      : %.3f GB" % total)
    print("Remaining       : %.3f GB" % (budget - total))
    if chosen:
        print("Largest selected: %s (%.3f GB)" % (chosen[-1][0], chosen[-1][1]))
    next_row = unique[len(chosen)] if len(unique) > len(chosen) else None
    if next_row:
        print("Next one needs  : %s (%.3f GB) - would not fit" % (next_row[0], next_row[1]))
    if not chosen:
        if unique:
            print("Nothing fits: the smallest model is %.3f GB" % unique[0][1])
        else:
            print("Nothing available for this platform: no model in the spreadsheet matched.")
    print("Written to      : %s" % out)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
