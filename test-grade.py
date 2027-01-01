#!/usr/bin/env python3
"""Run the full local Ollama benchmark test-and-grade cycle (TESTING-WORKFLOW steps 1-6).

The main-machine paths are derived relative to this script's folder
(`<home>\\tests` -> `<home>\\projects` and `<home>\\chief`). A portable copy is
self-contained: every local path resolves from the script's own folder.

Steps, in order:
  0. import new runs    copy new ollama-run-* families from Z:\\ai-results into the results worktree
  1. tested-matrix      main: run update-test + sync to the portable folder's catalogs;
                        portable: copy tested-matrix.csv from Z:\\ai-test-scripts\\catalogs
                        (or --portable-source) into the script folder
  2. make-tests         regenerate run-new-tests.py from the matrix
  3. run-new-tests      run the missing tests (asks y/N unless --yes)
  4. grade new runs     ensure/refresh Chief eval templates, prepare runs, copy template
                        snapshots, OpenCode grader, --accept-all + check/report
  5. update-grades      refresh the main results worktree's grading.txt and copy it to the portable folder
     commit+push        stage ai-results + grading.txt on the results branch and push origin/results
  6. remove-omits       update omit-models.txt, prune tier lists, optional remove prompt

Import/commit/push run on the main machine only; portable mode skips them.

Portable version note:
  If this script is run from a portable copy it uses the portable scripts and local
  data in its own folder (`results/`, `catalogs/`, `grading.txt`, `omit-models.txt`).
  Portable step 1 and step 4 copy the canonical `tested-matrix.csv` and `grading.txt`
  from Z:\\ai-test-scripts into the script folder; if Z: is unreachable they keep the
  existing local copies. Pass `--portable-source <folder>` to use another source.
  Portable step 4 does not grade or run the evaluator. Step 5 (update-grades), Z
  import, and results git commit/push are skipped; grading.txt is never written back
  to the source.

Early-warning audit (in step 4):
  After grading, step 4 scans the runs for rows that reached the 3-hour total timeout
  limit, records their metrics in early-warning-metrics.json beside this script, and
  appends a human-readable update to early-warning-updates.txt. The guardrail metrics
  used by the benchmark runners are stored in the same JSON and are read by the
  runners so long-condition misses are carried forward to future runs.

Usage:
    python test-grade.py                 # run all steps
    python test-grade.py --dry-run       # preview every step; writes nothing
    python test-grade.py --yes           # no y/N prompts (never uninstalls models)
    python test-grade.py --skip-tests    # skip step 3, still grade/update steps 4-6
    python test-grade.py --import-only   # import Z runs + commit/push results branch, then exit
    python test-grade.py --templates-only  # ensure/refresh Chief prompt templates, then exit
    python test-grade.py --templates-only --dry-run  # preview template preflight only
    python test-grade.py --only say-ok   # pass --only to run-new-tests (step 3)
"""
import argparse
import csv
import datetime
import hashlib
import importlib.util
import json
import os
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
from pathlib import Path

SCRIPT_DIR = Path(__file__).resolve().parent


def _home_root_for(script_dir):
    """Resolve the user-profile root without naming a specific user."""
    parent = script_dir.parent
    if (parent / "projects").is_dir() or (parent / "chief").is_dir():
        return parent
    if parent.name.lower() == "projects":
        return parent.parent
    return parent


HOME_ROOT = _home_root_for(SCRIPT_DIR)
AI_EVAL_DIR = HOME_ROOT / "projects" / "AI-Eval"
EVAL_SCRIPT = AI_EVAL_DIR / "evaluate-results.py"
TEMPLATE_STORE_DIR = AI_EVAL_DIR / "eval_templates.py"
CHIEF_TEMPLATE_ROOT = HOME_ROOT / "chief" / "folder-chief-main" / "chief" / "grading" / "templates"
WORKTREE_ROOT = HOME_ROOT / "projects" / "results"
WORKTREE_RESULTS = WORKTREE_ROOT / "ai-results"
WORKTREE_GRADING = WORKTREE_ROOT / "grading.txt"
# Main-machine-only shared paths. Portable mode resolves everything from SCRIPT_DIR.
Z_RESULTS = Path(os.environ.get("TEST_GRADE_Z_RESULTS", r"Z:\ai-results"))
PORTABLE_SYNC_DIR = Path(
    os.environ.get("TEST_GRADE_PORTABLE_SYNC_DIR", r"Z:\ai-test-scripts")
)
PORTABLE_TEST_MATRIX = SCRIPT_DIR / "catalogs" / "tested-matrix.csv"
PORTABLE_TEST_GRADING = SCRIPT_DIR / "grading.txt"
RUN_ID_RE = re.compile(r"^ollama-run-\d{8}-\d{9}-[0-9a-f]{4}(?:-outputs)?(?:\.csv|\.done|-failed\.txt)?$")

PACK_FILE = "eval-input.md"
KEY_FILE = "eval-key.csv"
PROPOSAL_FILE = "eval-proposals.csv"
TEMPLATE_FILE = "eval-template.md"
GRADE_FILE = "eval-grades.csv"

EARLY_METRICS_FILE = "early-warning-metrics.json"
EARLY_UPDATES_FILE = "early-warning-updates.txt"
THREE_HOUR_SECONDS = 10800.0
DEFAULT_EARLY_METRICS = {
    "loop_tail_keep": 12000,
    "loop_tail_max": 24000,
    "loop_window_words": 60,
    "loop_shingle_size": 4,
    "loop_shingle_threshold": 0.50,
    "loop_tail_shingle_threshold": 0.55,
    "loop_combine_shingle": 0.35,
    "loop_repeat_count": 6,
    "loop_short_unit_min_chars": 60,
    "low_rate_min_tokens_per_sec": 1.0,
    "slow_min_seconds": 60,
    "slow_min_tokens": 5,
}


def log(message=""):
    print(message, flush=True)


def heading(step, title):
    log("")
    log("=" * 78)
    log("STEP %d/6: %s" % (step, title))
    log("=" * 78)


def run_cmd(cmd, cwd=None, label=None):
    if label:
        log(label)
    log("$ " + subprocess.list2cmdline([str(x) for x in cmd]))
    return subprocess.call([str(x) for x in cmd], cwd=str(cwd) if cwd else None)


def has_local_machine_layout():
    """Main-machine mode requires the actual results worktree, not just a path."""
    try:
        return ((WORKTREE_ROOT / ".git").exists()
                and WORKTREE_RESULTS.is_dir())
    except OSError:
        return False


def is_portable(args):
    if args.portable:
        return True
    try:
        resolved = SCRIPT_DIR.resolve()
        projects_root = (HOME_ROOT / "projects").resolve()
        if projects_root in resolved.parents and has_local_machine_layout():
            # A project worktree (for example projects\\ai-tester) on the main
            # machine is the source copy, not a portable folder.
            return False
        if (SCRIPT_DIR / "README-PORTABLE.md").is_file():
            # Portable copies keep this marker even when placed beside the
            # main-machine worktrees on another machine.
            return True
        if has_local_machine_layout():
            return False
    except OSError:
        pass
    # No main-machine results worktree here: this is a portable copy.
    return True


def results_root_for(portable):
    if portable:
        # Portable mode never borrows the main-machine results worktree.
        return SCRIPT_DIR / "results"
    return WORKTREE_RESULTS


def portable_source_dir(args=None):
    """Where a portable copy reads its canonical matrix/grading input.

    Portable step 1 and step 4 default to the canonical Z: portable share. Local
    outputs still resolve from SCRIPT_DIR. An explicit --portable-source or
    TEST_GRADE_PORTABLE_SOURCE overrides the source; relative values resolve
    against the script folder.
    """
    explicit = getattr(args, "portable_source", "") if args is not None else ""
    if not explicit:
        explicit = os.environ.get("TEST_GRADE_PORTABLE_SOURCE", "").strip()
    if explicit:
        source = Path(explicit).expanduser()
        if not source.is_absolute():
            source = SCRIPT_DIR / source
        return source
    return PORTABLE_SYNC_DIR


def portable_grading_input(portable, dry_run=False, source_dir=None):
    """Portable step 4: copy grading.txt as read-only input into the script folder."""
    if not portable:
        return 0
    source_dir = Path(source_dir) if source_dir else SCRIPT_DIR
    source = source_dir / "grading.txt"
    destination = SCRIPT_DIR / "grading.txt"
    log("Portable grading.txt source: %s" % source)
    log("Portable grading.txt target: %s (read-only input; never written back)" % destination)
    if not source.is_file():
        if destination.is_file():
            log("Warning: %s not found; keeping existing %s" % (source, destination))
            return 0
        log("Warning: grading.txt not found at %s or %s; continuing without it"
            % (source, destination))
        return 0
    return copy_file_if_changed(source, destination, dry_run, "grading.txt")


def early_metrics_path():
    return SCRIPT_DIR / EARLY_METRICS_FILE


def early_updates_path():
    return SCRIPT_DIR / EARLY_UPDATES_FILE


def load_early_metrics_data():
    """Load early-warning-metrics.json, filling in the current defaults."""
    data = {
        "version": 1,
        "source": "early-warning.txt + 3-hour timeout audit",
        "updated": "",
        "metrics": dict(DEFAULT_EARLY_METRICS),
        "timeout_audit": {"records": {}, "summary": {}},
        "updates": [],
    }
    path = early_metrics_path()
    if path.is_file():
        try:
            loaded = json.loads(path.read_text(encoding="utf-8"))
            if isinstance(loaded, dict):
                metrics = dict(DEFAULT_EARLY_METRICS)
                metrics.update(loaded.get("metrics") or {})
                audit = loaded.get("timeout_audit") or {}
                records = audit.get("records") or {}
                if not isinstance(records, dict):
                    records = {}
                data["metrics"] = metrics
                data["timeout_audit"] = {
                    "records": records,
                    "summary": audit.get("summary") or {},
                }
                data["updates"] = loaded.get("updates") or []
                data["updated"] = loaded.get("updated") or ""
                data["version"] = loaded.get("version") or 1
                data["source"] = loaded.get("source") or data["source"]
        except (OSError, ValueError) as exc:
            log("Warning: could not read %s (%s); using defaults." % (path, exc))
    return data


def scan_three_hour_timeouts(results_root):
    """Return rows whose request reached the 3-hour total timeout limit."""
    found = []
    csv_files = sorted(results_root.rglob("ollama-run-*.csv"))
    for csv_path in csv_files:
        try:
            with csv_path.open("r", encoding="utf-8-sig", newline="") as handle:
                rows = list(csv.DictReader(handle))
        except (OSError, csv.Error):
            continue
        run_id = csv_path.stem
        try:
            rel_csv = csv_path.relative_to(results_root).as_posix()
        except ValueError:
            rel_csv = str(csv_path)
        for row in rows:
            note = row.get("notes") or ""
            status = row.get("status") or ""
            low_note = note.lower()
            low_status = status.lower()
            if "timed out" not in low_note and "timed out" not in low_status:
                continue
            try:
                wall_s = float(row.get("wall_s") or 0)
            except ValueError:
                wall_s = 0.0
            # Exclude startup timeouts (~300s) and idle stalls; keep rows whose
            # wall clock reached the 3-hour total limit (or notes say so).
            reached_3h = wall_s >= THREE_HOUR_SECONDS * 0.99
            if not reached_3h and "timed out after 10800s" not in low_note:
                continue
            match = re.search(r"\((\d+)\s+tokens", low_note)
            tokens = int(match.group(1)) if match else None
            rate = (tokens / wall_s) if (tokens is not None and wall_s > 0) else None
            model = row.get("model") or ""
            run_index = row.get("run_index") or ""
            key = "%s|%s|%s" % (rel_csv, run_index, model)
            found.append({
                "key": key,
                "run_id": run_id,
                "csv": rel_csv,
                "run_index": run_index,
                "model": model,
                "status": status,
                "wall_s": round(wall_s, 2),
                "tokens_received": tokens,
                "tokens_per_sec": round(rate, 3) if rate is not None else None,
                "notes": note,
            })
    return len(csv_files), found


def audit_three_hour_timeouts(results_root, dry_run=False, portable=False):
    """Step 4 audit: record 3-hour timeout rows and save the early-warning update."""
    if not results_root.is_dir():
        log("3-hour timeout audit skipped: results root not found: %s" % results_root)
        return 0
    try:
        run_count, rows = scan_three_hour_timeouts(results_root)
    except Exception as exc:
        log("3-hour timeout audit failed to scan %s: %s" % (results_root, exc))
        return 1

    data = load_early_metrics_data()
    metrics = data["metrics"]
    records = data["timeout_audit"]["records"]
    new_records = [rec for rec in rows if rec["key"] not in records]
    threshold = float(metrics.get("low_rate_min_tokens_per_sec") or 0.0)

    log("")
    log("--- 3-hour timeout audit ---")
    log("Scanned %d run CSV(s): %d row(s) reached the 3-hour total limit, %d new."
        % (run_count, len(rows), len(new_records)))
    for rec in rows:
        rate = rec["tokens_per_sec"]
        rate_text = ("%.3f tok/s" % rate) if rate is not None else "rate unknown"
        log("  %-38s wall=%ss tokens=%s rate=%s"
            % (rec["model"], rec["wall_s"], rec["tokens_received"], rate_text))

    if dry_run:
        if new_records:
            log("Dry run: would record %d new 3-hour timeout row(s) in %s"
                % (len(new_records), early_metrics_path()))
        else:
            log("Dry run: timeout audit is already up to date.")
        return 0

    now = datetime.datetime.now().isoformat(timespec="seconds")
    for rec in new_records:
        rec = dict(rec)
        rec["recorded_at"] = now
        records[rec["key"]] = rec

    # Recompute audit metrics from every recorded 3-hour timeout.
    all_records = list(records.values())
    rates = [r.get("tokens_per_sec") for r in all_records
             if isinstance(r.get("tokens_per_sec"), (int, float))]
    summary = {
        "runs_scanned": run_count,
        "total_3h_timeout_rows": len(all_records),
        "distinct_models": len({r.get("model") for r in all_records}),
        "min_tokens_per_sec": round(min(rates), 3) if rates else None,
        "median_tokens_per_sec": round(statistics.median(rates), 3) if rates else None,
        "max_tokens_per_sec": round(max(rates), 3) if rates else None,
        "low_rate_guard_threshold": threshold,
        "low_rate_guard_cases": sum(1 for r in rates if threshold > 0 and r < threshold),
        "repetition_guard_cases": sum(1 for r in rates if r >= threshold),
        "last_scan": now,
        "latest_update_models": sorted({rec["model"] for rec in new_records}),
        "needs_guardrail_review": any(
            r >= threshold for r in rates) if threshold > 0 else False,
    }
    data["metrics"] = metrics
    data["timeout_audit"] = {"records": records, "summary": summary}
    data["updated"] = now

    if new_records:
        entered = []
        for rec in sorted(new_records, key=lambda r: (r["run_id"], r["model"])):
            rate = rec.get("tokens_per_sec")
            if rate is None:
                guard = "unknown-rate"
            elif threshold > 0 and rate < threshold:
                guard = "low-rate guard (<%.2f tok/s)" % threshold
            else:
                guard = "repetition guard expected (rate %.3f >= %.2f)" % (rate, threshold)
            entered.append({
                "timestamp": now,
                "type": "3h_timeout_audit",
                "model": rec.get("model"),
                "run": rec.get("run_id"),
                "wall_s": rec.get("wall_s"),
                "tokens_received": rec.get("tokens_received"),
                "tokens_per_sec": rate,
                "guard_class": guard,
                "metrics": dict(metrics),
            })
        data.setdefault("updates", []).extend(entered)
        try:
            early_metrics_path().write_text(
                json.dumps(data, indent=2, sort_keys=False) + "\n", encoding="utf-8")
        except OSError as exc:
            log("FAILED to save %s: %s" % (early_metrics_path(), exc))
            return 1

        lines = [
            "",
            "=" * 78,
            "[%s] 3-hour timeout audit update" % now,
            "=" * 78,
            "Scanned %d run CSV(s); %d row(s) at the 3-hour limit; %d new record(s)."
            % (run_count, len(rows), len(new_records)),
            "Guardrail metrics: loop_tail_keep=%s loop_tail_max=%s "
            "loop_tail_shingle_threshold=%s loop_combine_shingle=%s "
            "low_rate_min_tokens_per_sec=%s"
            % (metrics.get("loop_tail_keep"), metrics.get("loop_tail_max"),
               metrics.get("loop_tail_shingle_threshold"),
               metrics.get("loop_combine_shingle"),
               metrics.get("low_rate_min_tokens_per_sec")),
        ]
        for rec in sorted(new_records, key=lambda r: (r["run_id"], r["model"])):
            rate = rec.get("tokens_per_sec")
            lines.append(
                "  NEW %-38s run=%s wall=%ss tokens=%s rate=%s notes=%s"
                % (rec.get("model"), rec.get("run_id"), rec.get("wall_s"),
                   rec.get("tokens_received"),
                   ("%.3f tok/s" % rate) if rate is not None else "unknown",
                   rec.get("notes")))
        try:
            with early_updates_path().open("a", encoding="utf-8", newline="\n") as handle:
                handle.write("\n".join(lines).rstrip() + "\n")
        except OSError as exc:
            log("FAILED to append %s: %s" % (early_updates_path(), exc))
            return 1
        log("Saved early-warning metrics update: %s" % early_metrics_path())
        log("Appended early-warning update log: %s" % early_updates_path())
    elif not early_metrics_path().is_file():
        try:
            early_metrics_path().write_text(
                json.dumps(data, indent=2, sort_keys=False) + "\n", encoding="utf-8")
            log("Saved early-warning metrics: %s" % early_metrics_path())
        except OSError as exc:
            log("FAILED to save %s: %s" % (early_metrics_path(), exc))
            return 1
    else:
        log("No new 3-hour timeout rows; %s is already current."
            % early_metrics_path())

    if new_records:
        log("Audit summary: %d recorded 3h timeout row(s), %d model(s); "
            "low-rate cases=%d, repetition-expected cases=%d."
            % (summary["total_3h_timeout_rows"], summary["distinct_models"],
               summary["low_rate_guard_cases"], summary["repetition_guard_cases"]))
    return 0


def scan_run_families(root):
    """Map 'relative/parent|run-id' -> list of run-family file paths."""
    root = Path(root)
    families = {}
    if not root.is_dir():
        return families
    for dirpath, _dirs, files in os.walk(str(root)):
        for name in files:
            path = Path(dirpath) / name
            if path.is_symlink():
                continue
            try:
                rel = path.relative_to(root)
            except ValueError:
                continue
            parts = rel.parts
            run_index = None
            run_id = None
            for index, part in enumerate(parts):
                match = RUN_ID_RE.match(part)
                if match:
                    run_index = index
                    run_id = re.match(r"ollama-run-\d{8}-\d{9}-[0-9a-f]{4}", part).group(0)
                    break
            if run_id is None:
                continue
            parent = "/".join(parts[:run_index])
            key = (parent + "|" if parent else "|") + run_id
            families.setdefault(key, []).append(rel)
    return families


def step0_import_from_z(results_root, dry_run=False, z_root=None):
    heading(0, "import new runs from Z:\\ai-results")
    z_root = Path(z_root) if z_root else Z_RESULTS
    if not z_root.is_dir():
        log("Z results root not reachable (%s); skipping import." % z_root)
        return 0, 0
    if not results_root.is_dir():
        log("FAILED: local results root not found: %s" % results_root)
        return 1, 0
    z_families = scan_run_families(z_root)
    local_families = scan_run_families(results_root)
    new_keys = sorted(set(z_families) - set(local_families))
    skipped = len(set(z_families) & set(local_families))
    files_to_copy = sum(len(z_families[key]) for key in new_keys)
    bytes_to_copy = sum((z_root / rel).stat().st_size
                        for key in new_keys for rel in z_families[key]
                        if (z_root / rel).is_file())
    per_machine = {}
    for key in new_keys:
        parent = key.split("|", 1)[0]
        machine = parent.split("/", 1)[0] if parent else "(root)"
        per_machine[machine] = per_machine.get(machine, 0) + 1
    machine_text = ", ".join("%s=%d" % (m, per_machine[m]) for m in sorted(per_machine)) or "none"
    log("Z source : %s" % z_root)
    log("Z runs   : %d families (%d already local, %d new) | by machine: %s"
        % (len(z_families), skipped, len(new_keys), machine_text))
    log("New runs : %d family(ies), %d files, %.2f MiB"
        % (len(new_keys), files_to_copy, bytes_to_copy / (1024.0 * 1024.0)))
    if dry_run:
        log("Dry run: would copy %d new run famil%s into %s"
            % (len(new_keys), "y" if len(new_keys) == 1 else "ies", results_root))
        return 0, len(new_keys)

    copied_files = 0
    copied_bytes = 0
    copied_runs = 0
    failures = []
    for key in new_keys:
        run_files = z_families[key]
        run_ok = True
        for rel in run_files:
            src = z_root / rel
            dst = results_root / rel
            if ".." in rel.parts:
                failures.append("%s (unsafe path)" % rel)
                run_ok = False
                continue
            if dst.exists():
                continue
            try:
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(str(src), str(dst))
                copied_files += 1
                copied_bytes += src.stat().st_size
            except OSError as exc:
                failures.append("%s (%s)" % (rel, exc))
                run_ok = False
        if run_ok:
            copied_runs += 1
    log("Imported : %d run(s), %d files, %.2f MiB into %s"
        % (copied_runs, copied_files, copied_bytes / (1024.0 * 1024.0), results_root))
    if failures:
        log("FAILED: %d file(s) could not be imported." % len(failures))
        for item in failures[:10]:
            log("  " + item)
        return 1, copied_runs
    return 0, copied_runs


def normalize_git_repo_root(repo_root=None):
    return Path(repo_root) if repo_root else WORKTREE_ROOT


def commit_and_push_results(args, imported_runs=0, repo_root=None, results_name="ai-results"):
    """Stage imported results + grading.txt on the results branch, commit, push."""
    log("")
    log("=" * 78)
    log("RESULTS GIT: commit and push results branch")
    log("=" * 78)
    if args.portable:
        log("Skipped results git commit/push on the portable copy.")
        return 0
    repo = normalize_git_repo_root(repo_root)
    if not (repo / ".git").exists() and not (repo / "HEAD").exists():
        log("FAILED: results git worktree not found: %s" % repo)
        return 1
    branch = subprocess.check_output(
        ["git", "-C", str(repo), "rev-parse", "--abbrev-ref", "HEAD"],
        text=True).strip()
    if branch != "results":
        log("FAILED: %s is on branch %r, expected 'results'; refusing to commit/push."
            % (repo, branch))
        return 1
    paths = [results_name, "grading.txt"]
    if args.dry_run:
        status = subprocess.run(
            ["git", "-C", str(repo), "status", "--porcelain", "--"] + paths,
            capture_output=True, text=True, check=False)
        changes = [line for line in status.stdout.splitlines() if line.strip()]
        log("Dry run: would %scommit and push results branch (%d changed path line(s))"
            % ("stage, " if changes else "", len(changes)))
        return 0

    rc = run_cmd(["git", "-C", str(repo), "add", "-A", "--"] + paths, cwd=repo)
    if rc != 0:
        log("FAILED: git add failed for results.")
        return rc
    diff = subprocess.run(["git", "-C", str(repo), "diff", "--cached", "--quiet"],
                          capture_output=True, text=True, check=False)
    if diff.returncode == 0:
        log("No results changes to commit or push.")
        return 0
    if diff.returncode != 1:
        log("FAILED: git diff --cached failed for results.")
        return 1
    staged = subprocess.check_output(
        ["git", "-C", str(repo), "diff", "--cached", "--name-only"],
        text=True).splitlines()
    has_grading = any(line.strip() == "grading.txt" for line in staged)
    if imported_runs:
        message = "Import %d new test run%s from Z:\\ai-results" % (
            imported_runs, "" if imported_runs == 1 else "s")
        if has_grading:
            message += " and refresh grading.txt"
    elif has_grading:
        message = "Refresh grading.txt"
    else:
        message = "Update results after test-grade"
    rc = run_cmd(["git", "-C", str(repo), "commit", "-m", message], cwd=repo)
    if rc != 0:
        log("FAILED: git commit failed for results.")
        return rc
    rc = run_cmd(["git", "-C", str(repo), "push", "origin", "results"], cwd=repo)
    if rc != 0:
        log("FAILED: git push origin results failed.")
        return rc
    log("Committed and pushed results branch: %s" % message)
    return 0


def copy_file_if_changed(source, destination, dry_run, label):
    """Copy source -> destination only when bytes differ; support dry-run."""
    source = Path(source)
    destination = Path(destination)
    if not source.is_file():
        log("FAILED: %s not found: %s" % (label, source))
        return 1
    try:
        if destination.is_file() and destination.resolve() == source.resolve():
            log("%s already at %s; nothing to copy." % (label, destination))
            return 0
    except OSError:
        pass
    if destination.is_file():
        try:
            if destination.read_bytes() == source.read_bytes():
                log("%s already current: %s" % (label, destination))
                return 0
        except OSError:
            pass
    if dry_run:
        log("Dry run: would copy %s -> %s" % (source, destination))
        return 0
    try:
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(str(source), str(destination))
    except OSError as exc:
        log("FAILED: could not copy %s -> %s: %s" % (source, destination, exc))
        return 1
    log("Copied %s: %s -> %s" % (label, source, destination))
    return 0


def step1_update_test(dry_run, results_root, portable=False, portable_source=None):
    if portable:
        heading(1, "tested-matrix.csv - use portable source")
        source_dir = Path(portable_source) if portable_source else SCRIPT_DIR
        source_matrix = source_dir / "catalogs" / "tested-matrix.csv"
        target_matrix = SCRIPT_DIR / "catalogs" / "tested-matrix.csv"
        log("Portable source : %s" % source_matrix)
        log("Portable target : %s" % target_matrix)
        if not source_matrix.is_file():
            if target_matrix.is_file():
                log("Warning: source matrix not reachable at %s; keeping existing %s"
                    % (source_matrix, target_matrix))
                return 0
            log("FAILED: tested-matrix.csv not found at %s or %s"
                % (source_matrix, target_matrix))
            return 1
        return copy_file_if_changed(
            source_matrix, target_matrix, dry_run, "tested-matrix.csv")

    heading(1, "update-test - refresh tested-matrix.csv")
    cmd = [
        sys.executable,
        str(SCRIPT_DIR / "update-test.py"),
        "--root", str(results_root),
        "--out", str(SCRIPT_DIR / "catalogs" / "tested-matrix.csv"),
    ]
    if dry_run:
        cmd.append("--dry-run")
    rc = run_cmd(cmd, cwd=SCRIPT_DIR)
    if rc != 0:
        return rc
    # Keep the portable copy's canonical matrix current for portable runs.
    portable_sync_matrix = PORTABLE_SYNC_DIR / "catalogs" / "tested-matrix.csv"
    if PORTABLE_SYNC_DIR.is_dir():
        return copy_file_if_changed(
            SCRIPT_DIR / "catalogs" / "tested-matrix.csv", portable_sync_matrix,
            dry_run, "portable tested-matrix.csv")
    log("Portable sync dir not reachable (%s); skipped matrix sync." % PORTABLE_SYNC_DIR)
    return 0


def step2_make_tests(dry_run, results_root, portable=False):
    heading(2, "make-tests - regenerate run-new-tests.py")
    matrix_path = PORTABLE_TEST_MATRIX if portable else SCRIPT_DIR / "catalogs" / "tested-matrix.csv"
    cmd = [
        sys.executable,
        str(SCRIPT_DIR / "make-tests.py"),
        "--matrix", str(matrix_path),
        "--runs-root", str(results_root),
        "--omit", str(SCRIPT_DIR / "omit-models.txt"),
        "--out", str(SCRIPT_DIR / "run-new-tests.py"),
    ]
    if dry_run:
        cmd.append("--dry-run")
    return run_cmd(cmd, cwd=SCRIPT_DIR)


def step3_run_new_tests(args):
    heading(3, "run-new-tests - run the missing tests")
    if args.skip_tests:
        log("Skipped step 3 (--skip-tests).")
        return 0, False
    cmd = [sys.executable, str(SCRIPT_DIR / "run-new-tests.py")]
    if args.dry_run:
        cmd.append("--dry-run")
    else:
        if args.only:
            cmd.extend(["--only", args.only])
        if args.yes:
            cmd.append("--yes")
    rc = run_cmd(cmd, cwd=SCRIPT_DIR)
    if args.dry_run:
        return (0 if rc == 0 else rc), False
    if rc != 0:
        # A completed runner can exit 1 when some models timed out/errored; those
        # runs still have valid rows and must be graded. Continue, with a warning.
        log("")
        log("WARNING: run-new-tests exited %d (some models may have timed out or errored)." % rc)
        log("         New run folders are still graded in step 4.")
        return 0, True
    return 0, False


def find_evaluator(portable=False):
    candidates = []
    if portable:
        candidates.append(SCRIPT_DIR / "evaluate-results.py")
    candidates.append(EVAL_SCRIPT)
    if not portable:
        candidates.append(SCRIPT_DIR / "evaluate-results.py")
    for candidate in candidates:
        if candidate.is_file():
            return candidate
    return None


def load_evaluator(eval_script=None):
    path = Path(eval_script) if eval_script else EVAL_SCRIPT
    if not path.is_file():
        raise RuntimeError("evaluate-results.py not found: %s" % path)
    sys.dont_write_bytecode = True
    spec = importlib.util.spec_from_file_location("ai_eval_results_for_test_grade", str(path))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def find_opencode_cli(explicit=""):
    if explicit:
        path = Path(explicit).expanduser()
        if path.is_file():
            return path
        found = shutil.which(explicit)
        if found:
            return Path(found)
        return None
    for name in ("opencode-cli", "opencode", "opencode-cli.exe", "opencode.exe"):
        found = shutil.which(name)
        if found:
            return Path(found)
    candidates = []
    appdata = os.environ.get("APPDATA", "")
    localappdata = os.environ.get("LOCALAPPDATA", "")
    if appdata:
        root = Path(appdata)
        candidates.extend(root.glob("rune-opencode*/cli/*/opencode-cli.exe"))
        candidates.extend(root.glob("opencode*/cli/*/opencode-cli.exe"))
    if localappdata:
        root = Path(localappdata)
        candidates.extend(root.glob("Programs/ai.opencode.desktop/**/opencode-cli.exe"))
    candidates = [p for p in candidates if p.is_file()]
    if not candidates:
        return None
    candidates.sort(key=lambda p: p.stat().st_mtime, reverse=True)
    return candidates[0]


def load_template_store():
    module_path = TEMPLATE_STORE_DIR
    if not module_path.is_file():
        fallback = SCRIPT_DIR / "eval_templates.py"
        if fallback.is_file():
            module_path = fallback
    if not module_path.is_file():
        raise RuntimeError("eval_templates.py not found: %s" % TEMPLATE_STORE_DIR)
    sys.dont_write_bytecode = True
    spec = importlib.util.spec_from_file_location("ai_eval_template_store_for_test_grade", str(module_path))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def load_make_tests_module():
    path = SCRIPT_DIR / "make-tests.py"
    sys.dont_write_bytecode = True
    spec = importlib.util.spec_from_file_location("ai_tester_make_tests_for_test_grade", str(path))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def active_prompt_items(results_root):
    """Return active prompt (label, text) pairs from tested-matrix/prompt map."""
    items = []
    try:
        make_tests = load_make_tests_module()
        texts = make_tests.prompt_texts(results_root)
        matrix = SCRIPT_DIR / "catalogs" / "tested-matrix.csv"
        with matrix.open("r", encoding="utf-8-sig", newline="") as handle:
            reader = csv.DictReader(handle)
            fields = reader.fieldnames or []
            rows = list(reader)
        columns = [c for c in fields if c not in ("model", "runs", "prompts", "avg")]
        active = [c for c in columns if make_tests.is_active_column(rows, c)]
        for label in active:
            if label == "unknown-prompt":
                # Placeholder column for runs with no prompt.txt; those are marked
                # ungradable instead of getting a template.
                continue
            prompt = texts.get(label, "")
            if prompt:
                items.append({"label": label, "prompt": prompt})
            else:
                log("Template preflight: warning: active prompt %r has no prompt text; skipping." % label)
    except Exception as exc:
        log("Template preflight: warning: could not read active prompt catalog: %s" % exc)
    return items


def pending_prompt_items(results_root, pending_runs=None):
    """Return prompt items from pending runs (pickable runs or ungraded folders)."""
    try:
        make_tests = load_make_tests_module()
    except Exception:
        make_tests = None
    items = []
    if pending_runs is not None:
        for run in pending_runs:
            prompt = getattr(run, "prompt", "") or ""
            if prompt:
                label = make_tests.prompt_label(prompt) if make_tests else ""
                items.append({"label": label or "", "prompt": prompt})
        return items
    if results_root.is_dir():
        for prompt_path in results_root.rglob("prompt.txt"):
            run_folder = prompt_path.parent
            if (run_folder / GRADE_FILE).is_file():
                continue
            try:
                prompt = prompt_path.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            if not prompt.strip():
                continue
            label = make_tests.prompt_label(prompt) if make_tests else ""
            items.append({"label": label or "", "prompt": prompt})
    return items


def preflight_templates(args, results_root, pending_runs=None, dry_run=None):
    if dry_run is None:
        dry_run = args.dry_run
    log("")
    log("Template preflight - Chief canonical templates")
    log("Template store: %s" % CHIEF_TEMPLATE_ROOT)
    try:
        store = load_template_store()
    except Exception as exc:
        log("FAILED: template store unavailable: %s" % exc)
        return 1

    items = active_prompt_items(results_root)
    items.extend(pending_prompt_items(results_root, pending_runs))
    if not items:
        log("No prompt text found; nothing to check.")
        return 0

    cli = find_opencode_cli(args.grader)
    generator = None
    if not dry_run and cli is None:
        def missing_cli(context):
            raise store.TemplateError(
                "OpenCode CLI not found for template generation. "
                "Pass --grader <path-to-opencode-cli> or set TEST_GRADE_OPENCODE."
            )
        generator = missing_cli

    try:
        results = store.check_or_refresh_templates(
            items,
            root=CHIEF_TEMPLATE_ROOT,
            generator=generator,
            cli_path=cli,
            dry_run=dry_run,
            generator_name="opencode-cli" if cli else "",
        )
    except Exception as exc:
        log("FAILED: template preflight: %s" % exc)
        return 1

    counts = {}
    for result in results:
        status = result.get("status", "?")
        counts[status] = counts.get(status, 0) + 1
        label = result.get("label") or ""
        log("  %-10s %-42s %s" % (status, result.get("key") or "-", label))
    log("Template preflight: %s"
        % ", ".join("%s=%d" % (key, counts[key]) for key in sorted(counts)))
    if dry_run:
        log("Dry run: template files not written.")
    return 0


def grader_prompt(folder):
    return (
        "You are the grader for one Ollama benchmark run. Work ONLY inside this folder: %s\n"
        "\n"
        "Read `eval-input.md` and `eval-template.md` completely. `eval-template.md` is the\n"
        "canonical reference answer and scoring rubric copied from Chief; do NOT modify it.\n"
        "Ignore any older wording in `eval-input.md` that asks you to write eval-template.md;\n"
        "the template is already provided. Do NOT open or read `eval-key.csv`.\n"
        "\n"
        "Write only `eval-proposals.csv` in that folder: header exactly\n"
        "`blind,score,verdict,reason`, then one row for EVERY model section\n"
        "(`### Model NN`) in `eval-input.md`, using the blind label exactly as shown\n"
        "(for example `Model 01`). `verdict` must be one of correct, partial, incorrect,\n"
        "ungradable. `score` is a whole number 0-100 for correct/partial/incorrect and blank\n"
        "for ungradable. `reason` is one concise line.\n"
        "\n"
        "Follow the grading scale in `eval-input.md` and the reference/rubric in\n"
        "`eval-template.md`. Judge the answer, not its length or speed. A model with no\n"
        "output is ungradable. Cover every listed model; do not invent models. Do not\n"
        "modify any other files. When `eval-proposals.csv` is written, reply GRADING_DONE.\n"
    ) % folder


def run_grader(folder, args):
    template_path = folder / TEMPLATE_FILE
    if not template_path.is_file():
        log("FAILED: missing template snapshot for grader: %s" % template_path)
        return 1
    template_before = hashlib.sha256(template_path.read_bytes()).hexdigest()
    cli = find_opencode_cli(args.grader)
    if cli is None:
        log("FAILED: OpenCode CLI not found. Pass --grader <path-to-opencode-cli> or set")
        log("        TEST_GRADE_OPENCODE. Could not grade: %s" % folder)
        return 1
    cmd = [str(cli), "run", "--auto", "--format", "default", grader_prompt(folder)]
    log("Grading pack with OpenCode grader: %s" % folder)
    rc = run_cmd(cmd, cwd=folder)
    if rc != 0:
        log("FAILED: grader exited %d for %s" % (rc, folder))
        return rc
    if not (folder / PROPOSAL_FILE).is_file():
        log("FAILED: grader did not write %s in %s" % (PROPOSAL_FILE, folder))
        return 1
    template_after = hashlib.sha256(template_path.read_bytes()).hexdigest()
    if template_after != template_before:
        log("FAILED: grader modified the canonical template snapshot: %s" % template_path)
        return 1
    return 0


def step4_grade(args, results_root, portable):
    heading(4, "copy grading.txt" if portable else "grade new runs - evaluate-results.py + OpenCode grader")
    if portable_grading_input(portable, args.dry_run, portable_source_dir(args)) != 0:
        return 1
    if portable:
        log("Portable step 4 complete: grading.txt available locally; no grading performed.")
        return 0

    eval_script = find_evaluator(portable)
    if eval_script is None:
        log("FAILED: evaluator not found (portable checks %s and %s)"
            % (SCRIPT_DIR / "evaluate-results.py", EVAL_SCRIPT))
        return 1
    log("Evaluator    : %s" % eval_script)
    if not results_root.is_dir():
        if portable:
            log("Portable results folder not found yet (%s); nothing to grade." % results_root)
            return 0
        log("FAILED: results root not found: %s" % results_root)
        return 1
    try:
        ev = load_evaluator(eval_script)
        runs = ev.discover([results_root.resolve()])
        ev.apply_skips(runs, ev.load_skips())
        pickable, tested, blocked, skipped = ev.partition(runs)
    except Exception as exc:
        log("FAILED: could not inspect runs with evaluate-results.py: %s" % exc)
        return 1

    log("Runs root : %s" % results_root.resolve())
    log("Runs      : %d total, %d already graded, %d to grade, %d no prompt, %d deferred"
        % (len(runs), len(tested), len(pickable), len(blocked), len(skipped)))

    rc = preflight_templates(args, results_root, pending_runs=pickable,
                             dry_run=args.dry_run)
    if rc != 0:
        log("FAILED: template preflight did not complete; stopping before grading.")
        return rc

    if not pickable and not blocked:
        log("Nothing to grade.")
        return audit_three_hour_timeouts(results_root, dry_run=args.dry_run, portable=portable)

    if args.dry_run:
        for run in pickable:
            log("  would prepare and grade: %s" % run.folder)
        for run in blocked:
            log("  would mark ungradable (no prompt.txt): %s" % run.folder)
        log("Dry run: no grading performed.")
        return audit_three_hour_timeouts(results_root, dry_run=True, portable=portable)

    try:
        store = load_template_store()
    except Exception as exc:
        log("FAILED: template store unavailable: %s" % exc)
        return 1

    failed = 0
    for run in blocked:
        log("")
        log("No prompt.txt - marking ungradable: %s" % run.folder)
        rc = run_cmd([sys.executable, str(eval_script), "--run", str(run.folder)])
        if rc != 0:
            failed += 1
            log("FAILED: could not mark ungradable: %s (exit %d)" % (run.folder, rc))

    for run in pickable:
        folder = run.folder
        log("")
        log("--- Grading %s ---" % folder)
        if not (folder / PACK_FILE).is_file():
            rc = run_cmd([sys.executable, str(eval_script), "--run", str(folder)])
            if rc != 0:
                failed += 1
                log("FAILED: could not prepare grading pack for %s (exit %d)" % (folder, rc))
                continue
        try:
            snapshot = store.copy_template_snapshot(folder, prompt=run.prompt)
        except store.TemplateError as exc:
            failed += 1
            log("FAILED: could not copy template snapshot for %s: %s" % (folder, exc))
            continue
        log("Template snapshot: %s (%s v%s; %s)"
            % (folder / TEMPLATE_FILE, snapshot.get("key", "?"),
               (snapshot.get("meta") or {}).get("template_version", "?"),
               snapshot.get("status", "?")))
        if not (folder / PROPOSAL_FILE).is_file():
            rc = run_grader(folder, args)
            if rc != 0:
                failed += 1
                continue
        rc = run_cmd([sys.executable, str(eval_script), "--run", str(folder), "--accept-all"])
        if rc != 0:
            failed += 1
            log("FAILED: --accept-all failed for %s (exit %d)" % (folder, rc))
            continue
        rc = run_cmd([sys.executable, str(eval_script), "--run", str(folder), "--check", "--report"])
        if rc != 0:
            failed += 1
            log("FAILED: --check --report failed for %s (exit %d)" % (folder, rc))
            continue
        log("Graded: %s" % folder)

    audit_rc = audit_three_hour_timeouts(results_root, dry_run=False, portable=portable)
    if failed:
        log("")
        log("Step 4 finished with %d failed run(s); stopping before update-grades." % failed)
        return 1
    return audit_rc


def step5_update_grades(args, results_root, portable):
    heading(5, "update-grades - refresh grading.txt on the main machine")
    if portable:
        log("Skipped step 5 on the portable copy: grading.txt is input-only there;")
        log("refresh it on the main machine (update-grades writes the worktree copy "
            "and syncs the portable folder's grading.txt).")
        return 0
    cmd = [
        sys.executable,
        str(SCRIPT_DIR / "update-grades.py"),
        "--root", str(results_root),
        "--out", str(WORKTREE_GRADING),
        "--portable-dir", str(PORTABLE_SYNC_DIR),
    ]
    if args.dry_run:
        cmd.append("--dry-run")
    return run_cmd(cmd, cwd=SCRIPT_DIR)


def step6_remove_omits(args, portable):
    heading(6, "remove-omits - update omit-models.txt and prune tier lists")
    script = SCRIPT_DIR / "remove-low-scoring-models.py"
    if args.dry_run:
        fd, temp_name = tempfile.mkstemp(prefix="test-grade-omit-", suffix=".txt")
        os.close(fd)
        # Seed the temporary copy with the real cumulative list so the preview
        # shows accurate new/kept counts without touching the real file.
        existing = SCRIPT_DIR / "omit-models.txt"
        if existing.is_file():
            try:
                shutil.copy2(existing, temp_name)
            except OSError:
                pass
        grading = (SCRIPT_DIR / "grading.txt") if portable else WORKTREE_GRADING
        cmd = [
            sys.executable, str(script),
            "--grading", str(grading),
            "--out", temp_name,
            "--dry-run", "--no-prune", "--no-sync",
        ]
        try:
            rc = run_cmd(cmd, cwd=SCRIPT_DIR)
        finally:
            try:
                os.unlink(temp_name)
            except OSError:
                pass
        return rc

    cmd = [sys.executable, str(script)]
    if portable:
        cmd.extend(["--grading", str(SCRIPT_DIR / "grading.txt")])
    if args.yes:
        # Safe automation: --yes alone skips the removal prompt and only writes
        # omit-models.txt/prunes the tier lists (never uninstalls models).
        cmd.append("--yes")
    return run_cmd(cmd, cwd=SCRIPT_DIR)


def build_parser():
    parser = argparse.ArgumentParser(
        prog="test-grade.py",
        description="Run TESTING-WORKFLOW steps 1-6 on this machine: update-test, "
                    "make-tests, run-new-tests, grade new runs, update-grades, remove-omits.")
    parser.add_argument("--dry-run", action="store_true",
                        help="preview every step without writing files or running tests")
    parser.add_argument("--yes", action="store_true",
                        help="do not ask y/N prompts in steps 3 and 6 (never uninstalls models)")
    parser.add_argument("--skip-tests", action="store_true",
                        help="skip step 3 (run-new-tests) and continue with grading/updating")
    parser.add_argument("--import-only", action="store_true",
                        help="import new runs from Z:\\ai-results, commit and push results branch, then exit")
    parser.add_argument("--templates-only", action="store_true",
                        help="ensure/refresh Chief prompt templates, then exit (main machine only; no grading)")
    parser.add_argument("--only", default="",
                        help="comma-separated prompt group labels passed to run-new-tests")
    parser.add_argument("--portable", action="store_true",
                        help="force portable mode (copy from Z:\\ai-test-scripts; skip step 5/git)")
    parser.add_argument("--portable-source", default="",
                        help="portable only: optional source folder/share for tested-matrix.csv "
                             "and grading.txt (default: Z:\\ai-test-scripts)")
    parser.add_argument("--grader", default=os.environ.get("TEST_GRADE_OPENCODE", ""),
                        help="path to opencode-cli for grading (default: auto-detect)")
    return parser


def main(argv=None):
    args = build_parser().parse_args(argv)
    portable = is_portable(args)
    results_root = results_root_for(portable)

    log("test-grade - full local test/grade cycle")
    log("Script folder : %s" % SCRIPT_DIR)
    log("Mode          : %s" % ("portable" if portable else "local machine"))
    log("Results root  : %s" % results_root)
    if portable:
        psource = portable_source_dir(args)
        try:
            source_is_script_dir = psource.resolve() == SCRIPT_DIR.resolve()
        except OSError:
            source_is_script_dir = False
        if source_is_script_dir:
            log("Grading input : %s (script folder; read-only; step 5 skipped)" % PORTABLE_TEST_GRADING)
        else:
            log("Grading input : %s (source %s; read-only; step 5 skipped)"
                % (PORTABLE_TEST_GRADING, psource / "grading.txt"))
        log("Template dir  : %s" % (SCRIPT_DIR / "catalogs"))
    else:
        log("Grading file  : %s" % WORKTREE_GRADING)
        log("Templates     : %s" % CHIEF_TEMPLATE_ROOT)
        log("Portable sync : %s" % PORTABLE_SYNC_DIR)
    if args.dry_run:
        log("DRY RUN       : nothing will be written or run")

    if args.templates_only:
        if portable:
            log("FAILED: --templates-only is for the main machine only (grading is main-only).")
            return 1
        log("Import/git   : skipped (--templates-only)")
        rc = preflight_templates(args, results_root, pending_runs=None,
                                 dry_run=args.dry_run)
        if rc != 0:
            return rc
        log("")
        log("=" * 78)
        log("test-grade templates-only finished.")
        log("=" * 78)
        return 0

    if args.import_only:
        if portable:
            log("FAILED: --import-only is for the main machine only.")
            return 1
        rc, imported_runs = step0_import_from_z(results_root, args.dry_run)
        if rc != 0:
            log("FAILED at import from Z:\\ai-results, exit %d" % rc)
            return rc
        rc = commit_and_push_results(args, imported_runs)
        if rc != 0:
            log("FAILED at results commit/push, exit %d" % rc)
            return rc
        log("")
        log("=" * 78)
        log("test-grade import-only finished: %d new run(s)." % imported_runs)
        log("=" * 78)
        return 0

    imported_runs = 0
    if portable:
        log("Import/git   : skipped on the portable copy (runs stay local; results branch is main-machine only)")
    else:
        rc, imported_runs = step0_import_from_z(results_root, args.dry_run)
        if rc != 0:
            log("FAILED at step 0 (import from Z:\\ai-results), exit %d" % rc)
            return rc

    rc = step1_update_test(args.dry_run, results_root, portable,
                           portable_source_dir(args) if portable else None)
    if rc != 0:
        log("FAILED at step 1 (tested-matrix), exit %d" % rc)
        return rc

    rc = step2_make_tests(args.dry_run, results_root, portable)
    if rc != 0:
        log("FAILED at step 2 (make-tests), exit %d" % rc)
        return rc

    rc, runner_warned = step3_run_new_tests(args)
    if rc != 0:
        log("FAILED at step 3 (run-new-tests), exit %d" % rc)
        return rc

    rc = step4_grade(args, results_root, portable)
    if rc != 0:
        log("FAILED at step 4 (grade new runs), exit %d" % rc)
        return rc

    rc = step5_update_grades(args, results_root, portable)
    if rc != 0:
        log("FAILED at step 5 (update-grades), exit %d" % rc)
        return rc

    if not portable:
        rc = commit_and_push_results(args, imported_runs)
        if rc != 0:
            log("FAILED at results commit/push, exit %d" % rc)
            return rc

    rc = step6_remove_omits(args, portable)
    if rc != 0:
        log("FAILED at step 6 (remove-omits), exit %d" % rc)
        return rc

    log("")
    log("=" * 78)
    log("test-grade finished: steps 1-6 completed%s."
        % (" with runner warnings" if runner_warned else ""))
    log("=" * 78)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
