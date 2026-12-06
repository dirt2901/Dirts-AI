#!/usr/bin/env bash
# ===========================================================================
#  enter-prompt-large-models-spreadsheet-unload.sh        (96 list entries)
#
#  Linux launcher for large. It starts the one runner,
#  ollama-bench.py, with this tier's list and nothing else.
#
#  Arguments are deliberately NOT accepted or forwarded. The prompt is typed
#  into the runner and sent as a JSON body, so no shell ever re-parses it.
#
#  For a different prompt, list or endpoint, call the runner directly:
#    python3 ollama-bench.py --list-file models-large.txt --prompt "your text"
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f ollama-bench.py ]; then
  printf 'Missing script: %s\n' "$here/ollama-bench.py" >&2
  printf '\nExit code: 1\n'
  exit 1
fi
if [ ! -f models-large.txt ]; then
  printf 'Missing model list: %s\n' "$here/models-large.txt" >&2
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

"$python" ollama-bench.py --list-file models-large.txt
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
