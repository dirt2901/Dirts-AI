#!/usr/bin/env bash
# ===========================================================================
#  evaluate-results.sh
#
#  Linux launcher for evaluate-results.py. Runs the script from this folder
#  with a Python 3 interpreter; flags after the file name are forwarded.
#
#  The script lists the Ollama runs that have not been graded yet, lets you
#  pick one by number, and writes eval-input.md (the prompt plus every model's
#  answer) for the grader. Runs already graded are never listed again, and a
#  run without prompt.txt is reported instead of guessed at.
#
#  Examples:
#    ./evaluate-results.sh
#    ./evaluate-results.sh 2
#    ./evaluate-results.sh --root /path/to/results
#    ./evaluate-results.sh --mark-ungradable
#    ./evaluate-results.sh --run "<run folder>" --check --report
# ===========================================================================
set -u

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1

if [ ! -f evaluate-results.py ]; then
  printf 'Missing script: %s\n' "$here/evaluate-results.py" >&2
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

"$python" evaluate-results.py "$@"
code=$?

printf '\n'
if [ "$code" -ne 0 ]; then
  printf 'Exit code: %s\n' "$code"
else
  printf 'Finished.\n'
fi
exit "$code"
