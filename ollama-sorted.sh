#!/usr/bin/env bash
# ===========================================================================
#  ollama-sorted.sh
#
#  Linux launcher for ollama-sorted.py. Runs the script from this folder with
#  a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script copies catalogs/ollama-dont-have.csv to
#  catalogs/ollama-sorted.csv sorted by size, smallest first, with a
#  running_total_gb column tallying the size so far.
#
#  Examples:
#    ./ollama-sorted.sh
#    ./ollama-sorted.sh --dry-run
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f ollama-sorted.py ]; then
  printf 'Missing script: %s\n' "$here/ollama-sorted.py" >&2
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

"$python" ollama-sorted.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
