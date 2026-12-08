#!/usr/bin/env bash
# ===========================================================================
#  update-ollama-models.sh
#
#  Linux launcher for update-ollama-models.py. It runs the script from this
#  folder with a Python 3 interpreter. Flags after the file name are forwarded,
#  so "bash update-ollama-models.sh --limit 5" works.
#
#  The script scrapes ollama.com for the model catalog, compares it with the
#  models installed on this machine (read from the local Ollama server), and
#  writes a CSV of what you do not have yet.
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f update-ollama-models.py ]; then
  printf 'Missing script: %s\n' "$here/update-ollama-models.py" >&2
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

"$python" update-ollama-models.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
