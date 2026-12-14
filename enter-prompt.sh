#!/usr/bin/env bash
# ===========================================================================
#  enter-prompt.sh
#
#  Linux launcher for enter-prompt.py. Runs the script from this folder with a
#  Python 3 interpreter; flags after the file name are forwarded.
#
#  The script asks which model size to run (large, small or tiny; tiny is the
#  default), then starts the matching launcher in this folder:
#    enter-prompt-large-models-spreadsheet-unload.sh
#    enter-prompt-small-models-spreadsheet-unload.sh
#    enter-prompt-tiny-models-spreadsheet-unload.sh
#  The tier launcher keeps the console, so its own prompts work as usual.
#
#  Examples:
#    ./enter-prompt.sh
#    ./enter-prompt.sh large
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f enter-prompt.py ]; then
  printf 'Missing script: %s\n' "$here/enter-prompt.py" >&2
  printf '\nExit code: 1\n'
  exit 1
fi

python=""
for candidate in python3 python; do
  if command -v "$candidate" >/dev/null 2>&1 &&
     "$candidate" -c 'import sys; raise SystemExit(0 if sys.version_info.major == 3 else 1)' >/dev/null 2>&1; then
    python=$candidate
    break
  fi
done
if [ -z "$python" ]; then
  printf 'Python 3 not found on PATH. Install it and try again.\n' >&2
  printf '\nExit code: 1\n'
  exit 1
fi

"$python" enter-prompt.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
