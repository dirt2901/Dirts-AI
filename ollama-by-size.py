#!/usr/bin/env python3
"""Copy the model spreadsheet into a new one, sorted by download size.

Input : the CSV written by update-ollama-models.py (model,weights,size_gb)
Output: the same rows, smallest download first, plus a running tally column

    model,weights,size_gb,running_total_gb

`running_total_gb` is the sum of size_gb from the smallest model down to that
row, so the last row is the total size of everything in the sheet.

Usage:
    python3 ollama-by-size.py
    python3 ollama-by-size.py --in results/ollama-models-missing.csv --out results/by-size.csv

Launchers for each platform:
    ollama-by-size.bat / .sh / .mac
"""
import argparse
import csv
import re
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
COLUMNS = ["model", "weights", "size_gb"]
OUT_COLUMNS = COLUMNS + ["model_type", "running_total_gb"]
MLX_RE = re.compile(r'(?:^|[-_.])mlx(?:$|[-_.])', re.IGNORECASE)


def model_type(name):
    """'mlx' for Apple-silicon MLX builds, 'standard' for everything else."""
    return "mlx" if MLX_RE.search(str(name)) else "standard"


class TallyError(Exception):
    pass


def read_rows(path):
    rows = []
    with path.open(newline="", encoding="utf-8") as handle:
        reader = csv.reader(handle)
        try:
            header = next(reader)
        except StopIteration:
            return rows
        if header[:3] != COLUMNS:
            raise TallyError("%s has unexpected columns (%s); expected %s"
                             % (path, ",".join(header), ",".join(COLUMNS)))
        extra = header[3:]
        if any(column not in ("model_type", "running_total_gb") for column in extra):
            raise TallyError("%s has unexpected extra columns (%s)"
                             % (path, ",".join(extra)))
        type_index = header.index("model_type") if "model_type" in header else None
        for line_no, record in enumerate(reader, start=2):
            if not record or not any(cell.strip() for cell in record):
                continue
            if len(record) < 3:
                raise TallyError("%s line %d has %d fields, expected at least 3"
                                 % (path, line_no, len(record)))
            model, weights, size_text = record[0], record[1], record[2]
            try:
                size = float(size_text)
            except ValueError:
                raise TallyError("%s line %d: size_gb '%s' is not a number"
                                 % (path, line_no, size_text)) from None
            if size < 0:
                raise TallyError("%s line %d: size_gb is negative (%s)"
                                 % (path, line_no, size_text))
            kind = "standard"
            if type_index is not None and len(record) > type_index and record[type_index].strip():
                kind = record[type_index].strip()
            else:
                kind = model_type(model)
            if kind not in ("mlx", "standard"):
                raise TallyError("%s line %d: model_type '%s' is not mlx or standard"
                                 % (path, line_no, kind))
            rows.append((model, weights, size, kind))
    return rows


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Copy the model spreadsheet into a new one sorted by "
                    "download size, with a running total column.")
    parser.add_argument("--in", dest="source",
                        default=str(Path("results") / "ollama-models-missing.csv"),
                        help="input CSV; relative paths resolve next to this "
                             "script (default: %(default)s).")
    parser.add_argument("--out",
                        default=str(Path("results") / "ollama-models-by-size.csv"),
                        help="output CSV; relative paths resolve next to this "
                             "script (default: %(default)s).")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out

    if not source.is_file():
        print("error: input spreadsheet not found: %s" % source, file=sys.stderr)
        print("Run update-ollama-models first, or pass --in.", file=sys.stderr)
        return 1
    try:
        rows = read_rows(source)
    except (TallyError, OSError) as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    # Smallest first; equal sizes keep a stable, readable order by name.
    rows.sort(key=lambda row: (row[2], row[0].lower()))

    written = []
    running = 0.0
    for model, weights, size, kind in rows:
        running += size
        written.append((model, weights, ("%.3f" % size).rstrip("0").rstrip("."),
                        kind, ("%.3f" % running).rstrip("0").rstrip(".")))

    try:
        out.parent.mkdir(parents=True, exist_ok=True)
        with out.open("w", newline="", encoding="utf-8") as handle:
            writer = csv.writer(handle, lineterminator="\r\n")
            writer.writerow(OUT_COLUMNS)
            writer.writerows(written)
    except OSError as exc:
        print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
        return 1

    print("Wrote %d models to %s" % (len(written), out))
    if written:
        print("Smallest: %s (%s GB)" % (written[0][0], written[0][2]))
        print("Largest : %s (%s GB)" % (written[-1][0], written[-1][2]))
    print("Total   : %.1f GB" % running)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
