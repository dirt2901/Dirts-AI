#!/usr/bin/env python3
"""Make run-new-tests from tested-matrix.csv: the benchmark tests not done yet.

Reads the model x prompt spreadsheet (`tested-matrix.csv`, written by update-test.py), works
out which installed models have a blank cell for an active prompt, and writes
`run-new-tests.py` next to this script - a small driver that runs exactly those missing
tests through the normal benchmark runner (enter-prompt-models-spreadsheet-safe.ps1 on
Windows, ollama-bench.py elsewhere).

What counts as tested:
    - a number, 'tested', or a failure label (loop, slow, timeout, startup, idle,
      repeat-limit, metrics, error) means tested and is not repeated
    - a blank cell, or a model missing from the matrix, means not tested

Which prompts count as active:
    a prompt column is eligible only if at least one model has a numeric score in it, so the
    deferred gforth prompts and 'unknown-prompt' are skipped automatically.

Which models:
    every installed model from /api/tags except those in omit-models.txt - models that were
    removed from storage are never re-tested.

Prompt texts for the active prompt labels are built in (and can be extended in
catalogs/prompt-texts.csv), so this script works on another machine without the results
tree. If a local results/ folder exists next to this script, prompt.txt files found there
are used as well. The spreadsheet catalogs/tested-matrix.csv is the snapshot of what has
already been tested - refresh it from the main machine after grading.

Usage:
    python3 make-tests.py
    python3 make-tests.py --dry-run
    python3 make-tests.py --matrix C:\\path\\tested-matrix.csv --out C:\\path\\run-new-tests.py

Launchers: make-tests.bat / .sh / .mac
"""
import argparse
import csv
import json
import sys
import urllib.request
from collections import Counter, defaultdict
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
DEFAULT_MATRIX = SCRIPT_DIR / "catalogs" / "tested-matrix.csv"
DEFAULT_OMIT = SCRIPT_DIR / "omit-models.txt"
DEFAULT_OUT = SCRIPT_DIR / "run-new-tests.py"
# Local results folder next to this script, when present (portable: no absolute paths).
DEFAULT_RUNS = SCRIPT_DIR / "results"
DEFAULT_API = "http://127.0.0.1:11434"

# Exact prompt texts for the known prompt labels. The matrix only stores short column
# labels, so the portable copy carries the texts here instead of needing a results tree.
KNOWN_PROMPTS = {
    "17+25": "What is 17 + 25? Reply with only the integer.",
    "200w-caching": "write about 200 words on caching",
    "reboot-plan": "make a plan to find the cause of a reboot on windows 11",
    "hypervisors": (
        "make a list of hypervisors that run under Windows 11, Linux and Mac that describes "
        "how to install them as well as the pros and cons and save this in a text file called "
        "vm.txt"
    ),
}
PROMPT_TEXTS_FILE = SCRIPT_DIR / "catalogs" / "prompt-texts.csv"


def prompt_label(text):
    t = " ".join((text or "").lower().split())
    if "17 + 25" in t:
        return "17+25"
    if "200 words" in t and "cach" in t:
        return "200w-caching"
    if "reboot" in t:
        return "reboot-plan"
    if "hypervisor" in t:
        return "hypervisors"
    if "c89" in t and "gforth" in t:
        return "gforth-c89"
    if "6502" in t:
        return "gforth-6502"
    return ""


def prompt_texts(runs_root):
    """Exact prompt text for each known label, without needing the results tree.

    Priority: bundled KNOWN_PROMPTS, then catalogs/prompt-texts.csv (label,prompt rows),
    then any prompt.txt files under runs_root (local results/ when present).
    """
    texts = dict(KNOWN_PROMPTS)
    if PROMPT_TEXTS_FILE.is_file():
        with PROMPT_TEXTS_FILE.open(encoding="utf-8-sig", newline="") as handle:
            for row in csv.DictReader(handle):
                label = (row.get("label") or "").strip()
                text = " ".join((row.get("prompt") or "").split())
                if label and text:
                    texts[label] = text
    found = defaultdict(Counter)
    if runs_root.is_dir():
        for path in runs_root.rglob("prompt.txt"):
            raw = " ".join(path.read_text(encoding="utf-8", errors="replace").split())
            label = prompt_label(raw)
            if label:
                found[label][raw] += 1
    for label, counter in found.items():
        texts[label] = counter.most_common(1)[0][0]
    return texts


def installed_models(api):
    with urllib.request.urlopen(api.rstrip("/") + "/api/tags", timeout=15) as response:
        payload = json.loads(response.read().decode("utf-8"))
    return [m.get("name") for m in payload.get("models", []) if m.get("name")]


def has_chat_template(api, model):
    """False for base/text models whose template is just '{{ .Prompt }}' (or empty)."""
    payload = json.dumps({"model": model}).encode("utf-8")
    request = urllib.request.Request(api.rstrip("/") + "/api/show", data=payload,
                                     headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(request, timeout=15) as response:
        data = json.loads(response.read().decode("utf-8"))
    template = (data.get("template") or "").strip()
    return template not in ("", "{{ .Prompt }}")


def read_omitted(path):
    if not path.is_file():
        return set()
    names = set()
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            names.add(name)
    return names


def is_active_column(rows, column):
    """A prompt is active when at least one model has a numeric score in its column."""
    for row in rows:
        value = (row.get(column) or "").strip()
        if not value or value == "tested":
            continue
        try:
            float(value)
            return True
        except ValueError:
            continue
    return False


def build_plan(matrix_path, runs_root, api, omit_path):
    with matrix_path.open(encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        fields = reader.fieldnames or []
        rows = list(reader)

    prompt_cols = [c for c in fields if c not in ("model", "runs", "prompts", "avg")]
    active = [c for c in prompt_cols if is_active_column(rows, c)]
    skipped_cols = [c for c in prompt_cols if c not in active]

    texts = prompt_texts(runs_root)
    installed = installed_models(api)
    omitted = read_omitted(omit_path)
    candidates = [m for m in installed if m not in omitted]

    # Base/text models have no chat template and generate without stopping on a chat prompt.
    chat_candidates = []
    for model in candidates:
        try:
            if has_chat_template(api, model):
                chat_candidates.append(model)
        except Exception:
            chat_candidates.append(model)
    non_chat = len(candidates) - len(chat_candidates)
    candidates = chat_candidates

    tested_cells = set()
    known_models = set()
    for row in rows:
        model = (row.get("model") or "").strip()
        if not model:
            continue
        known_models.add(model)
        for col in active:
            if (row.get(col) or "").strip():
                tested_cells.add((model, col))

    plan = []
    for col in active:
        text = texts.get(col, "")
        missing = [m for m in candidates if (m, col) not in tested_cells]
        if text and missing:
            plan.append({"label": col, "prompt": text, "models": missing})
    return plan, active, skipped_cols, len(candidates), len(rows), len(known_models), texts, non_chat


LAUNCHER_HEAD = '''"""Generated by make-tests.py on {stamp} from tested-matrix.csv.

Runs only the (model, prompt) tests that have not been tested yet, one prompt at a time,
through the normal benchmark runner:
    Windows : powershell -File enter-prompt-models-spreadsheet-safe.ps1 -Prompt ... -Model ... -Yes
    other   : python ollama-bench.py --prompt ... --model ... --yes

Usage:
    python3 run-new-tests.py             # asks before running
    python3 run-new-tests.py --dry-run   # show the plan, run nothing
    python3 run-new-tests.py --yes       # no confirmation
    python3 run-new-tests.py --only 17+25
    python3 run-new-tests.py --exclude-csv <results.csv> --exclude model1,model2

Re-run make-tests.py after new tests land to regenerate this file; it is overwritten.
"""
import argparse
import csv
import subprocess
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent
PLAN = {plan!r}

RUNNER_WIN = SCRIPT_DIR / "enter-prompt-models-spreadsheet-safe.ps1"
RUNNER_NIX = SCRIPT_DIR / "ollama-bench.py"


def command_for(prompt, models, api, mode, num_ctx):
    joined = ",".join(models)
    if sys.platform == "win32":
        cmd = ["powershell", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", str(RUNNER_WIN),
               "-Prompt", prompt, "-Model", joined, "-Yes"]
        if api:
            cmd += ["-Api", api]
        if mode and mode != "chat":
            cmd += ["-Mode", mode.capitalize()]
        if num_ctx:
            cmd += ["-NumCtx", str(num_ctx)]
        return cmd
    cmd = [sys.executable, str(RUNNER_NIX), "--prompt", prompt, "--model", joined, "--yes"]
    if api:
        cmd += ["--api", api]
    if mode and mode != "chat":
        cmd += ["--mode", mode]
    if num_ctx:
        cmd += ["--num-ctx", str(num_ctx)]
    return cmd


def main(argv=None):
    parser = argparse.ArgumentParser(prog="run-new-tests.py",
                                     description="Run the benchmark tests not yet done.")
    parser.add_argument("--dry-run", action="store_true", help="show the plan; run nothing")
    parser.add_argument("--yes", action="store_true", help="do not ask for confirmation")
    parser.add_argument("--only", default="", help="run only these prompt groups (comma-separated labels)")
    parser.add_argument("--exclude", default="",
                        help="comma-separated model names to drop from the plan")
    parser.add_argument("--exclude-csv", default="",
                        help="drop models already listed in this results CSV")
    parser.add_argument("--api", default="", help="Ollama base URL for the runner")
    parser.add_argument("--mode", default="chat", choices=["chat", "generate"])
    parser.add_argument("--num-ctx", type=int, default=0)
    args = parser.parse_args(argv)

    excluded = set()
    for name in args.exclude.split(","):
        if name.strip():
            excluded.add(name.strip())
    if args.exclude_csv:
        with open(args.exclude_csv, encoding="utf-8-sig", newline="") as handle:
            for row in csv.DictReader(handle):
                name = (row.get("model") or "").strip()
                if name:
                    excluded.add(name)
    wanted = [x.strip() for x in args.only.split(",") if x.strip()]
    groups = []
    for group in PLAN:
        if wanted and group["label"] not in wanted:
            continue
        models = [m for m in group["models"] if m not in excluded]
        groups.append({{"label": group["label"], "prompt": group["prompt"], "models": models}})
    total = sum(len(g["models"]) for g in groups)
    if not groups or not total:
        print("Nothing to run: every active prompt is already tested for every candidate model.")
        return 0

    print("New tests to run: %d group(s), %d model test(s)" % (len(groups), total))
    for group in groups:
        print("  %-14s %3d model(s)  prompt: %s"
              % (group["label"], len(group["models"]), group["prompt"][:90]))
    if args.dry_run:
        print("dry run - nothing run")
        return 0
    if not args.yes:
        sys.stdout.write("Run them now? [y/N]: ")
        sys.stdout.flush()
        answer = sys.stdin.readline()
        if answer.strip().lower() not in ("y", "yes"):
            print("Cancelled. Nothing run.")
            return 0

    failures = 0
    for group in groups:
        cmd = command_for(group["prompt"], group["models"], args.api, args.mode, args.num_ctx)
        print("")
        print("== %s: %d model(s) ==" % (group["label"], len(group["models"])))
        code = subprocess.call(cmd)
        print("   exit %d" % code)
        if code != 0:
            failures += 1
    print("")
    print("Groups run: %d, failed: %d" % (len(groups), failures))
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
'''


def launchers():
    bat = """@echo off
rem ===========================================================================
rem  run-new-tests.bat - Windows launcher for run-new-tests.py
rem
rem  Runs only the model/prompt tests that have not been tested yet. The plan
rem  is embedded in run-new-tests.py; regenerate it with make-tests.bat.
rem
rem  Examples:
rem    run-new-tests.bat --dry-run
rem    run-new-tests.bat
rem    run-new-tests.bat --yes
rem    run-new-tests.bat --only 17+25
rem ===========================================================================
setlocal
if not exist "%~dp0run-new-tests.py" (
  echo Missing script: %~dp0run-new-tests.py
  exit /b 1
)
set "PY="
py -3 -c "import sys" >nul 2>&1
if not errorlevel 1 set "PY=py -3"
if not defined PY (
  python -c "import sys" >nul 2>&1
  if not errorlevel 1 set "PY=python"
)
if not defined PY (
  echo Python 3 not found on PATH.
  exit /b 1
)
%PY% "%~dp0run-new-tests.py" %*
exit /b %ERRORLEVEL%
"""
    nix = """#!/usr/bin/env bash
# ===========================================================================
#  run-new-tests.sh - Linux launcher for run-new-tests.py
#  Runs only the model/prompt tests that have not been tested yet.
#  Examples:
#    ./run-new-tests.sh --dry-run
#    ./run-new-tests.sh
#    ./run-new-tests.sh --yes
#    ./run-new-tests.sh --only 17+25
# ===========================================================================
set -u
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit 1
cd "$here" || exit 1
if [ ! -f run-new-tests.py ]; then
  printf 'Missing script: %s\\n' "$here/run-new-tests.py" >&2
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
  printf 'Python 3 not found on PATH.\\n' >&2
  exit 1
fi
"$python" run-new-tests.py "$@"
"""
    mac = nix.replace("run-new-tests.sh - Linux launcher", "run-new-tests.mac - macOS launcher (bash run-new-tests.mac)").replace("./run-new-tests.sh", "bash run-new-tests.mac")
    return {"run-new-tests.bat": bat, "run-new-tests.sh": nix, "run-new-tests.mac": mac}


def main(argv=None):
    parser = argparse.ArgumentParser(
        prog="make-tests.py",
        description="Build run-new-tests.py from tested-matrix.csv for the tests not yet done.")
    parser.add_argument("--matrix", default=str(DEFAULT_MATRIX))
    parser.add_argument("--runs-root", default=str(DEFAULT_RUNS))
    parser.add_argument("--api", default=DEFAULT_API)
    parser.add_argument("--omit", default=str(DEFAULT_OMIT))
    parser.add_argument("--out", default=str(DEFAULT_OUT))
    parser.add_argument("--dry-run", action="store_true", help="show the plan; write nothing")
    args = parser.parse_args(argv)

    matrix_path = Path(args.matrix).expanduser()
    if not matrix_path.is_file():
        print("make-tests: spreadsheet not found: %s (copy catalogs/tested-matrix.csv from the main machine or run update-test.py)" % matrix_path,
              file=sys.stderr)
        return 1
    try:
        plan, active, skipped_cols, candidates, n_rows, n_known, texts, non_chat = build_plan(
            matrix_path, Path(args.runs_root), args.api, Path(args.omit).expanduser())
    except Exception as problem:  # noqa: BLE001 - report network/CSV problems plainly
        print("make-tests: %s" % problem, file=sys.stderr)
        return 1

    from datetime import datetime
    out = Path(args.out).expanduser()
    print("spreadsheet : %s (%d model rows)" % (matrix_path, n_rows))
    print("active prompts: %s" % ", ".join(active))
    if skipped_cols:
        print("skipped cols: %s  (no numeric score any model - deferred/unknown)" % ", ".join(skipped_cols))
    print("candidate models: %d installed (omit-models excluded; %d non-chat texts models skipped)"
          % (candidates, non_chat))
    print("not tested   : %d group(s), %d model test(s)"
          % (len(plan), sum(len(g["models"]) for g in plan)))
    for group in plan:
        print("  %-14s %3d model(s)" % (group["label"], len(group["models"])))
    missing_texts = [c for c in active if not (texts.get(c) or "").strip()]
    if missing_texts:
        print("warning: no prompt text for active prompt column(s): %s"
              " - add label,prompt rows to catalogs/prompt-texts.csv" % ", ".join(missing_texts),
              file=sys.stderr)
    if not plan:
        print("Nothing missing: every active prompt is tested for every candidate model.")
    if args.dry_run:
        print("dry run - nothing written")
        return 0

    stamp = datetime.now().strftime("%Y-%m-%d %H:%M")
    out.write_text(LAUNCHER_HEAD.format(stamp=stamp, plan=plan), encoding="utf-8", newline="\n")
    for name, content in launchers().items():
        target = out.parent / name
        text = content.replace("\r\n", "\n").replace("\n", "\r\n") if name.endswith(".bat") else content
        target.write_text(text, encoding="utf-8", newline="")
    print("written      : %s" % out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
