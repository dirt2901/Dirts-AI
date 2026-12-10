#!/usr/bin/env python3
"""Run today's model scripts in the order they were made.

  1. build-ignore-list.py      record what Ollama has, plus the weeded models
  2. update-ollama-models.py   scrape ollama.com, refresh the missing-models sheet
  3. ollama-by-size.py        rank it by download size with a running total
  4. get-new-ollama-models.py  pick what fits in a size budget
  5. load-ollama-new-models.py pull, verify and pre-load them
  6. remove-weeded-models.py   uninstall weeded models an old run left installed
  7. update-model-lists.py    add them to models-large/small/tiny.txt
  8. prune-model-lists.py     drop listed models that no longer load

Step 1 writes ignore-models.txt and step 2 uses it, so a model you already have
(or one that cannot chat) is neither scraped into the missing sheet nor left
sitting in it from an earlier run.

Each step runs as its own process with its own checks and exit code; if a step
fails the pipeline stops there and exits with that code. Nothing is guessed and
no step is skipped silently. The load step is the exception by design: a model
it cannot pull or load is noted and the run carries on, so the list steps still
add everything that did install. The weeded-model step works the same way: a
delete it cannot do is noted and the run carries on.

Usage:
    python3 get-updates.py            # asks for a size; Enter = 1 GB
    python3 get-updates.py 100
    python3 get-updates.py 100 --dry-run
    python3 get-updates.py 50 --yes --keep-loaded

Launchers for each platform:
    get-updates.bat / .sh / .mac  <size in GB>
"""
import argparse
import math
import subprocess
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent

STEPS = [
    ("build-ignore-list.py", "record the models Ollama has and the weeded ones"),
    ("update-ollama-models.py", "refresh the missing-models spreadsheet from ollama.com"),
    ("ollama-by-size.py", "rank it by download size with a running total"),
    ("get-new-ollama-models.py", "pick the models that fit the size budget"),
    ("load-ollama-new-models.py", "pull, verify and pre-load them"),
    ("remove-weeded-models.py", "uninstall weeded models an older run left installed"),
    ("update-model-lists.py", "add them to the large/small/tiny model lists"),
    ("prune-model-lists.py", "drop any listed model that no longer loads"),
]


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Run the model scripts in order: ignore list, update, rank, "
                    "pick, load, uninstall weeded models, and add the installed "
                    "models to the tier lists.")
    parser.add_argument("size_gb", nargs="?", default=None, metavar="SIZE_GB",
                        help="Download budget in gigabytes for the pick step. "
                             "Always asked for; this value is the default and "
                             "pressing Enter uses it (1 when omitted).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--limit", type=int, default=0, metavar="N",
                        help="Only scrape the first N catalog entries (quick look).")
    parser.add_argument("--dry-run", action="store_true",
                        help="Run steps 1-4 and show what would be installed, "
                             "without pulling anything or changing the tier "
                             "lists. The ignore list is still refreshed.")
    parser.add_argument("--yes", action="store_true",
                        help="Do not ask before the installs.")
    parser.add_argument("--keep-loaded", action="store_true",
                        help="Leave the installed models resident.")
    args = parser.parse_args(argv)

    size = args.size_gb
    # Always ask, and let a command-line value act as the default: Enter keeps
    # it, typing another number overrides it. With no console (EOF) the
    # command-line value, or 1 GB, is used.
    default = size if size else "1"
    try:
        answer = input("Download size in GB [%s]: " % default).strip()
    except EOFError:
        answer = ""
    size = answer if answer else default
    try:
        size_value = float(size)
    except ValueError:
        print("error: '%s' is not a number of gigabytes" % size, file=sys.stderr)
        return 2
    if not math.isfinite(size_value) or size_value <= 0:
        print("error: the size must be a positive number of gigabytes (got %s)" % size,
              file=sys.stderr)
        return 2
    print("Using %s GB for this run." % size)

    missing = [name for name, _ in STEPS if not (SCRIPT_DIR / name).is_file()]
    if missing:
        print("error: missing script(s) next to this one: %s" % ", ".join(missing),
              file=sys.stderr)
        return 1

    common = ["--api", args.api]
    if args.allow_remote:
        common.append("--allow-remote")
    update_args = list(common)
    if args.limit > 0:
        update_args += ["--limit", str(args.limit)]
    load_args = list(common)
    if args.yes:
        load_args.append("--yes")
    if args.keep_loaded:
        load_args.append("--keep-loaded")
    remove_args = list(common)
    if args.yes:
        remove_args.append("--yes")

    commands = [
        [sys.executable, str(SCRIPT_DIR / STEPS[0][0])] + common,
        [sys.executable, str(SCRIPT_DIR / STEPS[1][0])] + update_args,
        [sys.executable, str(SCRIPT_DIR / STEPS[2][0])],
        [sys.executable, str(SCRIPT_DIR / STEPS[3][0]), size],
        [sys.executable, str(SCRIPT_DIR / STEPS[4][0])] + load_args,
        [sys.executable, str(SCRIPT_DIR / STEPS[5][0])] + remove_args,
        [sys.executable, str(SCRIPT_DIR / STEPS[6][0])] + common,
        [sys.executable, str(SCRIPT_DIR / STEPS[7][0])] + common,
    ]

    ran = 0
    for number, ((script, purpose), command) in enumerate(zip(STEPS, commands), start=1):
        if args.dry_run and number >= 5:
            print("")
            print("=== Step %d of %d: %s - skipped (--dry-run) ==="
                  % (number, len(STEPS), script))
            if number == len(STEPS):
                print("Nothing was pulled, no weeded model was removed and the "
                      "model lists were not changed.")
            continue
        print("")
        print("=== Step %d of %d: %s - %s ===" % (number, len(STEPS), script, purpose))
        print("    %s" % " ".join(command[1:]))
        result = subprocess.run(command, cwd=str(SCRIPT_DIR))
        ran += 1
        if result.returncode != 0:
            print("")
            print("Step %d failed with exit code %d; stopping."
                  % (number, result.returncode), file=sys.stderr)
            return result.returncode if result.returncode != 0 else 1

    print("")
    print("Pipeline finished (%d of %d steps ran)." % (ran, len(STEPS)))
    print("  ignore-models.txt                   already have, or cannot chat")
    print("  results/ollama-models-missing.csv   what you do not have")
    print("  results/ollama-models-by-size.csv   ranked by size")
    print("  models-to-install.txt               what fits the budget")
    if not args.dry_run:
        print("  weeded-models.txt                   models with no chat support")
        print("  new-models-installed.txt            installed and loaded")
        print("  models-large/small/tiny.txt          updated with the new models")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
