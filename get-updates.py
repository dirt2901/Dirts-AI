#!/usr/bin/env python3
"""Run the monthly Ollama model update chain in order.

Asks for a download size in gigabytes (default 1G), then runs:

  1. get-ollama-models.py    only when due: last-ollama-pull.txt is missing
                             or at least 30 days old (--force runs it anyway)
  2. ollama-clean-models.py  catalog without MLX/no-chat rows
  3. ollama-dont-have.py     minus what Ollama already has
  4. ollama-sorted.py        by size with a running total
  5. pull-ollama-models.py   pulls/loads up to the size asked above; the size
                             is passed as its argument, so its prompt starts
                             at the same budget (just press Enter there)
  6. update-model-lists.py   appends verified-loaded models, then prunes the
                             tiers to models installed in Ollama
  7. verify-ollama-models.py load-tests everything installed

Each step runs as its own process; if a step fails the chain stops there and
exits with that code. Nothing is scheduled in the background - run this about
once a month and the date file decides whether the catalog pull is due.

Usage:
    python3 get-updates.py            # asks, default 1G
    python3 get-updates.py 10         # asks, default 10G
    python3 get-updates.py --force    # catalog pull even if not due

Launchers for each platform:
    get-updates.bat / .sh / .mac
"""
import argparse
import math
import re
import subprocess
import sys
from datetime import date
from decimal import Decimal, InvalidOperation
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
LAST_PULL = SCRIPT_DIR / "last-ollama-pull.txt"
DUE_DAYS = 30
SIZE_RE = re.compile(r'^(\d+(?:\.\d+)?)\s*(gb|g|mb|m|tb|t)?$', re.IGNORECASE)


def parse_size_gb(text):
    """'1', '1G', '1GB', '500M', '1.5TB' -> Decimal gigabytes; None if invalid."""
    match = SIZE_RE.match(str(text or "").strip())
    if not match:
        return None
    try:
        value = Decimal(match.group(1))
    except InvalidOperation:
        return None
    if value <= 0 or not math.isfinite(float(value)):
        return None
    unit = (match.group(2) or "gb").lower()
    if unit in ("m", "mb"):
        value /= Decimal(1000)
    elif unit in ("t", "tb"):
        value *= Decimal(1000)
    return value


def format_decimal(value):
    return format(value.normalize(), "f")


def ask(question):
    try:
        return input(question)
    except EOFError:
        return ""


def ask_size(default_text):
    """Ask for the budget until one parses; Enter/EOF keeps the default."""
    while True:
        answer = ask("Download size in GB [%sG]: " % default_text)
        text = answer.strip() or default_text
        size = parse_size_gb(text)
        if size is not None:
            return size
        print("error: '%s' is not a size. Use a number of gigabytes such as 1, "
              "1.5, 500m or 2tb." % text, file=sys.stderr)


def read_last_pull(path):
    """The recorded last-pull date, or None when missing/unreadable."""
    try:
        text = path.read_text(encoding="utf-8").strip()
    except (OSError, UnicodeDecodeError):
        return None
    if not text:
        return None
    try:
        return date.fromisoformat(text.split()[0])
    except ValueError:
        return None


def monthly_due(path, force=False, due_days=DUE_DAYS):
    """(due, explanation) for the once-a-month catalog pull."""
    if force:
        return True, "forced with --force"
    last = read_last_pull(path)
    if last is None:
        return True, "no last-pull date recorded"
    age = (date.today() - last).days
    if age >= due_days:
        return True, "last pull %s (%d days ago)" % (last.isoformat(), age)
    return False, "last pull %s (%d days ago)" % (last.isoformat(), age)


def run_step(number, total_hint, script, purpose, extra):
    command = [sys.executable, str(SCRIPT_DIR / script)] + list(extra)
    print("")
    print("=== Step %s: %s - %s ===" % (number, script, purpose))
    print("    %s" % " ".join(command[1:]))
    result = subprocess.run(command, cwd=str(SCRIPT_DIR))
    if result.returncode != 0:
        print("")
        print("Step %s (%s) failed with exit code %d; stopping."
              % (number, script, result.returncode), file=sys.stderr)
        return result.returncode
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Monthly Ollama update: refresh the catalog if due, then "
                    "clean, don't-have, sorted, pull to a gigabyte budget, "
                    "update and prune the tier lists, and verify every "
                    "installed model.")
    parser.add_argument("size_gb", nargs="?", default=None, metavar="SIZE_GB",
                        help="Download budget passed to pull-ollama-models; "
                             "acts as the default in the size prompt (1G when "
                             "omitted). Accepts 1, 1.5, 500m, 2tb.")
    parser.add_argument("--force", action="store_true",
                        help="Run get-ollama-models.py even when "
                             "last-ollama-pull.txt says it is not due yet.")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL forwarded to the steps that "
                             "take one (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    args = parser.parse_args(argv)

    default_text = "1"
    if args.size_gb is not None:
        parsed_default = parse_size_gb(args.size_gb)
        if parsed_default is None:
            print("error: '%s' is not a size. Use a number of gigabytes such "
                  "as 1, 1.5, 500m or 2tb." % args.size_gb, file=sys.stderr)
            return 2
        default_text = format_decimal(parsed_default)

    budget = ask_size(default_text)
    size_arg = format_decimal(budget)
    print("")
    print("Budget           : %s GB (passed to pull-ollama-models.py)" % size_arg)

    api_args = ["--api", args.api]
    if args.allow_remote:
        api_args.append("--allow-remote")

    due, why = monthly_due(LAST_PULL, force=args.force)
    step = 0
    if due:
        step += 1
        code = run_step(step, None, "get-ollama-models.py",
                        "monthly catalog pull (%s)" % why, [])
        if code:
            return code
    else:
        print("")
        print("Monthly catalog  : skipped (%s; due again at %d days)" % (why, DUE_DAYS))

    steps = [
        ("ollama-clean-models.py", "catalog without MLX/no-chat rows", []),
        ("ollama-dont-have.py", "minus what Ollama already has", api_args),
        ("ollama-sorted.py", "by size with a running total", []),
        ("pull-ollama-models.py",
         "pull and load up to %s GB" % size_arg, [size_arg] + api_args),
        ("update-model-lists.py",
         "append verified-loaded models and prune uninstalled ones from the tiers",
         api_args),
        ("verify-ollama-models.py", "load-test every installed model", api_args),
    ]
    for script, purpose, extra in steps:
        step += 1
        code = run_step(step, None, script, purpose, extra)
        if code:
            return code

    print("")
    print("Update finished (%d step(s) ran)." % step)
    print("  catalogs/ollama-models.csv        catalog pull (when due)")
    print("  catalogs/ollama-clean-models.csv  without MLX/no-chat")
    print("  catalogs/ollama-dont-have.csv     minus installed")
    print("  catalogs/ollama-sorted.csv        by size, running total")
    print("  new-models-loaded.txt            verified by the pull step")
    print("  models-that-dont-load.txt        failures from the verify step")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
