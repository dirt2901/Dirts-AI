#!/usr/bin/env python3
"""Copy the don't-have spreadsheet sorted by size, with a running total.

Reads catalogs/ollama-dont-have.csv (written by ollama-dont-have.py) and writes
catalogs/ollama-sorted.csv sorted by size_gb ascending, smallest first. One
extra column, running_total_gb, is appended: after each row it holds the total
download size of that model and every smaller model above it, so the rows that
fit a budget can be read straight off the sheet.

Rows whose size is blank or not a number sort last, in model order, and add
nothing to the total. The input's columns, row values and (apart from the new
column) layout are preserved exactly; if the input already has a
running_total_gb column its values are recomputed in place.

Usage:
    python3 ollama-sorted.py
    python3 ollama-sorted.py --dry-run
    python3 ollama-sorted.py --in catalogs/ollama-dont-have.csv --out catalogs/ollama-sorted.csv

Launchers for each platform:
    ollama-sorted.bat / .sh / .mac
"""
import argparse
import csv
import sys
from decimal import Decimal, InvalidOperation
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
TOTAL_COLUMN = "running_total_gb"


class SortedError(Exception):
    pass


def parse_size(value):
    """Decimal size from a cell, or None when blank/unreadable."""
    try:
        size = Decimal(str(value or "").strip())
    except InvalidOperation:
        return None
    return size if size.is_finite() and size >= 0 else None


def format_size(value):
    """Decimal without trailing zeros: 5.200 -> '5.2', 0 -> '0'."""
    return format(value.normalize(), "f")


def read_rows(path):
    """(fieldnames, rows) from the spreadsheet; model/size columns required."""
    try:
        handle = path.open(newline="", encoding="utf-8")
    except FileNotFoundError:
        raise SortedError(
            "%s not found. Run ollama-dont-have.py first to build it." % path) from None
    except OSError as exc:
        raise SortedError("cannot read %s: %s" % (path, exc)) from None
    with handle:
        reader = csv.DictReader(handle)
        fieldnames = reader.fieldnames or []
        missing = [name for name in ("model", "size_gb") if name not in fieldnames]
        if missing:
            raise SortedError("%s has no %s column(s); refusing to sort it"
                              % (path, ", ".join(missing)))
        rows = []
        for line_no, row in enumerate(reader, start=2):
            if None in row:
                raise SortedError("%s line %d has more fields than the header"
                                  % (path, line_no))
            rows.append({name: ("" if row.get(name) is None else row.get(name))
                         for name in fieldnames})
    return fieldnames, rows


def sorted_rows(rows):
    """Rows by ascending size (unreadable last), with the running total added.

    Returns (sorted rows, total size, rows without a readable size).
    """
    def sort_key(row):
        size = parse_size(row.get("size_gb"))
        return (size is None, size if size is not None else Decimal(0),
                str(row.get("model") or "").lower())

    ordered = sorted(rows, key=sort_key)
    total = Decimal(0)
    unsized = 0
    for row in ordered:
        size = parse_size(row.get("size_gb"))
        if size is None:
            unsized += 1
        else:
            total += size
        row[TOTAL_COLUMN] = format_size(total)
    return ordered, total, unsized


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Copy catalogs/ollama-dont-have.csv to "
                    "catalogs/ollama-sorted.csv sorted by size with a running "
                    "total column.")
    parser.add_argument("--in", dest="source",
                        default=str(Path("catalogs") / "ollama-dont-have.csv"),
                        help="spreadsheet to sort; relative paths resolve next "
                             "to this script (default: %(default)s).")
    parser.add_argument("--out", default=str(Path("catalogs") / "ollama-sorted.csv"),
                        help="sorted copy to write; relative paths resolve next "
                             "to this script (default: %(default)s).")
    parser.add_argument("--dry-run", action="store_true",
                        help="Report the sort and total, write nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    if source.resolve() == out.resolve():
        print("error: --in and --out are the same file (%s); refusing to "
              "overwrite the input" % source, file=sys.stderr)
        return 2

    try:
        fieldnames, rows = read_rows(source)
    except SortedError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    ordered, total, unsized = sorted_rows(rows)
    out_fields = list(fieldnames)
    if TOTAL_COLUMN not in out_fields:
        out_fields.append(TOTAL_COLUMN)

    if not args.dry_run:
        try:
            out.parent.mkdir(parents=True, exist_ok=True)
            with out.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.DictWriter(handle, fieldnames=out_fields,
                                        lineterminator="\r\n", extrasaction="ignore")
                writer.writeheader()
                writer.writerows(ordered)
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    print("Input             : %s (%d row(s))" % (source, len(rows)))
    print("Sorted copy       : %d row(s)%s"
          % (len(ordered), " (dry run - nothing written)" if args.dry_run else ""))
    print("Total size        : %s GB" % format_size(total))
    if unsized:
        print("Without a size    : %d row(s), sorted last" % unsized)
    if not args.dry_run:
        print("Written to        : %s" % out)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
