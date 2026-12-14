#!/usr/bin/env python3
"""Copy the catalog spreadsheet without the MLX and no-chat models.

Reads catalogs/ollama-models.csv (written by get-ollama-models.py) and writes
catalogs/ollama-clean-models.csv containing only the rows that are proven
standard, chat-capable models:

    mlx = no   and   chat = yes

Rows flagged mlx=yes and rows flagged chat=no are left out. By default a row
whose mlx or chat flag is "unknown" is left out too - a clean copy should only
contain models that passed both tests. Pass --keep-unknown to keep those rows
anyway (only the positively flagged mlx=yes and chat=no rows are removed).

Models recorded in ollama-400-errors.txt (every model verify-ollama-models.py
saw Ollama answer HTTP 400 for, even after uninstalling it) are left out as
well, so a model that slipped through a catalog flag cannot come back into the
clean spreadsheet. Use --errors to point at another file, or --errors "" to
skip that filter.

Models listed in omit-models.txt (written by remove-low-scoring-models.py, the
ones that graded below the threshold) are left out too. Use --omit to point at
another file, or --omit "" to skip that filter.

The header, column order, row order and cell values of kept rows are preserved
exactly; this is the input spreadsheet minus the excluded rows.

Usage:
    python3 ollama-clean-models.py
    python3 ollama-clean-models.py --dry-run
    python3 ollama-clean-models.py --keep-unknown
    python3 ollama-clean-models.py --in catalogs/ollama-models.csv --out catalogs/ollama-clean-models.csv

Launchers for each platform:
    ollama-clean-models.bat / .sh / .mac
"""
import argparse
import csv
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
REQUIRED_COLUMNS = ("model", "size_gb", "parameter_size", "mlx", "chat")
YES_VALUES = {"yes", "y", "true", "1"}
NO_VALUES = {"no", "n", "false", "0"}


class CleanError(Exception):
    pass


def flag_state(value):
    """True/False for a recognized flag value, None when it is unknown."""
    text = str(value or "").strip().lower()
    if text in YES_VALUES:
        return True
    if text in NO_VALUES:
        return False
    return None


def read_rows(path):
    """(fieldnames, rows) from the spreadsheet; shape-checked, never guessed."""
    try:
        handle = path.open(newline="", encoding="utf-8")
    except FileNotFoundError:
        raise CleanError(
            "%s not found. Run get-ollama-models.py first to build it." % path) from None
    except OSError as exc:
        raise CleanError("cannot read %s: %s" % (path, exc)) from None
    with handle:
        reader = csv.DictReader(handle)
        fieldnames = reader.fieldnames or []
        missing = [name for name in REQUIRED_COLUMNS if name not in fieldnames]
        if missing:
            raise CleanError("%s has no %s column(s); refusing to filter it"
                             % (path, ", ".join(missing)))
        rows = []
        for line_no, row in enumerate(reader, start=2):
            if None in row:
                raise CleanError("%s line %d has more fields than the header"
                                 % (path, line_no))
            # Short rows read missing trailing cells as None; keep them blank.
            rows.append({name: ("" if row.get(name) is None else row.get(name))
                         for name in fieldnames})
    return fieldnames, rows


def filter_rows(rows, keep_unknown=False, errors=None, omitted=None):
    """Split rows into (kept, removed_mlx, removed_no_chat, removed_unknown,
    removed_400, removed_omitted)."""
    errors = errors or set()
    omitted = omitted or set()
    kept = []
    removed_mlx = 0
    removed_no_chat = 0
    removed_unknown = 0
    removed_400 = 0
    removed_omitted = 0
    for row in rows:
        key = normalized(row.get("model"))
        if key in errors:
            removed_400 += 1
            continue
        if key in omitted:
            removed_omitted += 1
            continue
        mlx = flag_state(row.get("mlx"))
        chat = flag_state(row.get("chat"))
        if mlx is True:
            removed_mlx += 1
            continue
        if chat is False:
            removed_no_chat += 1
            continue
        if not keep_unknown and (mlx is not False or chat is not True):
            removed_unknown += 1
            continue
        kept.append(row)
    return (kept, removed_mlx, removed_no_chat, removed_unknown, removed_400,
            removed_omitted)


def normalized(name):
    """Comparison key: spreadsheet protection off, ':latest' ignored."""
    text = str(name or "").strip()
    if text.startswith("'"):
        text = text[1:]
    text = text.lower()
    return text[:-len(":latest")] if text.endswith(":latest") else text


def read_name_list(path, what):
    """Normalized names from a list file ('#' comments); empty when absent."""
    if path is None:
        return set()
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        return set()
    except OSError as exc:
        raise CleanError("cannot read %s: %s" % (path, exc)) from None
    names = set()
    for line in text.splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            names.add(normalized(name))
    return names


def read_errors(path):
    """Normalized names from the HTTP 400 record; empty when absent/disabled."""
    return read_name_list(path, "HTTP 400 record")


def read_omitted(path):
    """Normalized names from omit-models.txt; empty when absent/disabled."""
    return read_name_list(path, "omit list")


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Copy catalogs/ollama-models.csv to "
                    "catalogs/ollama-clean-models.csv without the MLX models "
                    "and the models that cannot chat.")
    parser.add_argument("--in", dest="source",
                        default=str(Path("catalogs") / "ollama-models.csv"),
                        help="spreadsheet to filter; relative paths resolve "
                             "next to this script (default: %(default)s).")
    parser.add_argument("--out", default=str(Path("catalogs") / "ollama-clean-models.csv"),
                        help="clean copy to write; relative paths resolve next "
                             "to this script (default: %(default)s).")
    parser.add_argument("--keep-unknown", action="store_true",
                        help="Keep rows whose mlx/chat flag is unknown instead "
                             "of leaving them out of the clean copy.")
    parser.add_argument("--errors", default="ollama-400-errors.txt",
                        help="models that returned HTTP 400, kept out of the "
                             "clean copy; relative paths resolve next to this "
                             "script (default: %(default)s). Pass an empty "
                             "value to disable.")
    parser.add_argument("--omit", default="omit-models.txt",
                        help="models below the grading threshold (written by "
                             "remove-low-scoring-models.py), kept out of the "
                             "clean copy; relative paths resolve next to this "
                             "script (default: %(default)s). Pass an empty "
                             "value to disable.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Report what would be removed, write nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    errors_path = None
    if args.errors.strip():
        errors_path = Path(args.errors)
        if not errors_path.is_absolute():
            errors_path = SCRIPT_DIR / errors_path
    omit_path = None
    if args.omit.strip():
        omit_path = Path(args.omit)
        if not omit_path.is_absolute():
            omit_path = SCRIPT_DIR / omit_path
    if source.resolve() == out.resolve():
        print("error: --in and --out are the same file (%s); refusing to "
              "overwrite the input" % source, file=sys.stderr)
        return 2

    try:
        fieldnames, rows = read_rows(source)
        errors = read_errors(errors_path)
        omitted = read_omitted(omit_path)
    except CleanError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    (kept, removed_mlx, removed_no_chat, removed_unknown, removed_400,
     removed_omitted) = filter_rows(rows, keep_unknown=args.keep_unknown,
                                    errors=errors, omitted=omitted)

    if not args.dry_run:
        try:
            out.parent.mkdir(parents=True, exist_ok=True)
            with out.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.DictWriter(handle, fieldnames=fieldnames,
                                        lineterminator="\r\n")
                writer.writeheader()
                writer.writerows(kept)
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    print("Input            : %s (%d row(s))" % (source, len(rows)))
    print("Clean copy       : %d row(s)%s"
          % (len(kept), " (dry run - nothing written)" if args.dry_run else ""))
    print("Removed (mlx)    : %d" % removed_mlx)
    print("Removed (no chat): %d" % removed_no_chat)
    if not args.keep_unknown:
        print("Removed (unknown): %d" % removed_unknown)
    if errors_path is not None:
        print("Removed (HTTP 400): %d (from %s)"
              % (removed_400, errors_path.name))
    if omit_path is not None:
        print("Removed (omitted): %d (from %s)"
              % (removed_omitted, omit_path.name))
    if not args.dry_run:
        print("Written to       : %s" % out)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
