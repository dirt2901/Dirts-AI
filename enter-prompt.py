#!/usr/bin/env python3
"""Front end: ask which model size to run, then start that tier's launcher.

Asks:

    Model size (large/small/tiny) [tiny]:

Blank (or no console) uses tiny. Accepts the names or their first letters
(t, s, l); anything else is asked again. The matching launcher is then run
with the console left to it, so its own prompts work as usual:

    tiny   enter-prompt-tiny-models-spreadsheet-unload
    small  enter-prompt-small-models-spreadsheet-unload
    large  enter-prompt-large-models-spreadsheet-unload

The platform's launcher is chosen automatically: the .bat on Windows, the
.sh on Linux, the .mac on macOS. The launcher's exit code is returned.

Usage:
    python3 enter-prompt.py            # asks, default tiny
    python3 enter-prompt.py large      # asks, large as the default
    python3 enter-prompt.py small

Launchers for each platform:
    enter-prompt.bat / .sh / .mac
"""
import argparse
import os
import subprocess
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_TIER = "tiny"
TIERS = {
    "tiny": "enter-prompt-tiny-models-spreadsheet-unload",
    "small": "enter-prompt-small-models-spreadsheet-unload",
    "large": "enter-prompt-large-models-spreadsheet-unload",
}
ALIASES = {
    "t": "tiny", "tiny": "tiny",
    "s": "small", "small": "small",
    "l": "large", "large": "large",
}


def platform_extension():
    """Which launcher flavour this machine runs."""
    if sys.platform == "win32":
        return ".bat"
    if sys.platform == "darwin":
        return ".mac"
    return ".sh"


def launcher_path(tier):
    return SCRIPT_DIR / (TIERS[tier] + platform_extension())


def read_answer(prompt):
    """Read one line for the size prompt without reading past it.

    On a console input() is fine. When stdin is a pipe (piped answers, tests)
    Python's input() buffers ahead and would swallow lines meant for the tier
    launcher, so there the prompt is written and one byte at a time is read
    until the newline - the child still sees everything that follows.
    """
    sys.stdout.write(prompt)
    sys.stdout.flush()
    stdin = sys.stdin
    if stdin is None:
        raise EOFError
    if stdin.isatty():
        line = stdin.readline()
        if line == "":
            raise EOFError
        return line
    data = b""
    while True:
        try:
            chunk = os.read(stdin.fileno(), 1)
        except OSError:
            raise EOFError
        if not chunk:
            if not data:
                raise EOFError
            break
        if chunk == b"\n":
            break
        data += chunk
    return data.decode("utf-8", "replace")


def ask_tier(default):
    """Ask until a tier parses; blank or closed stdin (EOF) takes the default."""
    while True:
        try:
            answer = read_answer("Model size (large/small/tiny) [%s]: " % default)
        except EOFError:
            return default
        text = answer.strip().lower()
        if not text:
            return default
        choice = ALIASES.get(text)
        if choice:
            return choice
        print("error: '%s' is not a size. Choose large, small or tiny." % text,
              file=sys.stderr)


def run_launcher(launcher):
    """Run the tier launcher with this console attached; return its exit code."""
    if sys.platform == "win32":
        command = ["cmd", "/c", str(launcher)]
    else:
        command = ["bash", str(launcher)]
    try:
        return subprocess.call(command, cwd=str(SCRIPT_DIR))
    except OSError as exc:
        print("error: cannot start %s (%s)" % (launcher.name, exc), file=sys.stderr)
        return 1


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Ask which model size to run (large, small or tiny; "
                    "default tiny) and start that tier's launcher.")
    parser.add_argument("tier", nargs="?", default=None, type=str.lower,
                        choices=sorted(TIERS),
                        help="size offered as the default in the prompt "
                             "(tiny when omitted)")
    args = parser.parse_args(argv)

    tier = ask_tier(args.tier or DEFAULT_TIER)
    launcher = launcher_path(tier)
    if not launcher.is_file():
        print("error: missing launcher for %s: %s" % (tier, launcher),
              file=sys.stderr)
        return 1
    print("Starting the %s list: %s" % (tier, launcher.name), flush=True)
    return run_launcher(launcher)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
