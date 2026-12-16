#!/usr/bin/env python3
"""Remove Ollama models whose grading score is below a threshold.

Reads grading.txt (the model ranking produced by the evaluator), collects every model whose
average score is below --threshold, merges those names into omit-models.txt, and - only with
--remove - uninstalls the ones actually present in /api/tags.

omit-models.txt is cumulative: names already in the file are kept even when a later grading
run no longer mentions them, so a model that was removed cannot quietly reappear. Delete a
line by hand to put a model back in circulation. ollama-clean-models.py reads the same file
via --omit, so the pull pipeline stops offering those models.

grading.txt is kept beside this script so the folder can be moved to another machine as-is.
When a newer grading.txt exists in the results worktree, the local copy is refreshed on the
next run (compare timestamps only, so a newer local file is never clobbered). --no-sync
skips that, and --grading <path> reads somewhere else entirely.

Every run also deletes the listed models from models-large.txt, models-small.txt and
models-tiny.txt, so the benchmark tiers stop offering models that are gone. Only those lines
are removed; order and everything else is kept. --no-prune skips that step.

Default behaviour is safe and interactive: it writes the list, then asks what to remove.

    [Enter]  nothing - write omit-models.txt only
    low      - uninstall every model below the threshold (asks y/N)
    all      - that plus every model with no usable answer (asks y/N)

An empty answer or an unrecognised one removes nothing. When stdin is not a terminal the
prompt is skipped entirely and nothing is removed, so scripted use stays safe. Removal can
also be requested non-interactively with --remove, and every deletion is verified against
/api/tags before the next one.

Models with no score at all (the "NO SCORE AT ALL" section of grading.txt) are not "below
70" - they never produced a usable answer - so they are counted and reported but left out
of the list unless --include-ungraded is given.

Usage:
    python3 remove-low-scoring-models.py
    python3 remove-low-scoring-models.py --threshold 60
    python3 remove-low-scoring-models.py --remove
    python3 remove-low-scoring-models.py --remove --yes
    python3 remove-low-scoring-models.py --grading C:\\path\\grading.txt --out C:\\path\\omit-models.txt
    python3 remove-low-scoring-models.py --dry-run

Launchers for each platform:
    remove-low-scoring-models.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import shutil
import sys
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
# grading.txt is looked for in these places, in order. The first one that exists wins, so a
# copy of this folder on another machine only needs grading.txt beside the script.
# Where a freshly generated grading.txt may live on this machine. The copy beside the script is
# kept in step with the newest of these, so the whole folder can be moved to another machine.
SOURCE_CANDIDATES = [
    SCRIPT_DIR / "results" / "grading.txt",
    SCRIPT_DIR.parent / "results" / "grading.txt",
    Path(r"C:\Users\dirt\projects\results\grading.txt"),
]
LOCAL_GRADING = SCRIPT_DIR / "grading.txt"
GRADING_CANDIDATES = [LOCAL_GRADING] + SOURCE_CANDIDATES
DEFAULT_GRADING = LOCAL_GRADING
DEFAULT_OUT = SCRIPT_DIR / "omit-models.txt"


class OmitError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise OmitError("Invalid --api value '%s'. Expected a full URL such as "
                        "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise OmitError("Invalid --api scheme '%s'. Only http and https are supported."
                        % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise OmitError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host == "localhost"
    try:
        address = ipaddress.ip_address(host)
        loopback = loopback or address.is_loopback
    except ValueError:
        pass
    if not loopback and not allow_remote:
        raise OmitError("Refusing non-loopback endpoint %s without --allow-remote." % host)
    return text.rstrip("/")


def http_json(url, method="GET", payload=None, timeout=30):
    data = json.dumps(payload).encode("utf-8") if payload is not None else None
    headers = {"Content-Type": "application/json"} if data else {}
    req = request.Request(url, data=data, headers=headers, method=method)
    try:
        with OPENER.open(req, timeout=timeout) as response:
            body = response.read()
    except error.HTTPError as problem:
        raise OmitError("HTTP %s from %s" % (problem.code, url))
    except error.URLError as problem:
        raise OmitError("cannot reach %s (%s)" % (url, problem.reason))
    if not body.strip():
        return None
    try:
        return json.loads(body.decode("utf-8"))
    except ValueError:
        raise OmitError("non-JSON response from %s" % url)


def installed_models(api):
    payload = http_json("%s/api/tags" % api)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise OmitError("/api/tags did not return a model list")
    names = []
    for entry in payload["models"]:
        if isinstance(entry, dict) and entry.get("name"):
            names.append(entry["name"])
    return names


def newest_source():
    """The most recently written grading.txt among the worktree locations, if any."""
    found = [path for path in SOURCE_CANDIDATES if path.is_file()]
    if not found:
        return None
    return max(found, key=lambda path: path.stat().st_mtime)


def sync_grading(sync_enabled):
    """Refresh the copy beside this script from the newest worktree copy.

    Copies only when the local copy is missing or older, so a newer local file is never
    clobbered. Returns (path, note) where note is what happened.
    """
    source = newest_source()
    if source is None:
        if LOCAL_GRADING.is_file():
            return LOCAL_GRADING, "no worktree copy found; using the local copy"
        raise OmitError(
            "grading.txt not found. Looked in:\n"
            + "\n".join("  %s" % c for c in GRADING_CANDIDATES)
            + "\nCopy grading.txt beside this script, or pass --grading <path>.")
    if not sync_enabled:
        if LOCAL_GRADING.is_file():
            return LOCAL_GRADING, "sync disabled; using the local copy"
        return source, "sync disabled; using %s" % source
    if not LOCAL_GRADING.is_file():
        shutil.copy2(source, LOCAL_GRADING)
        return LOCAL_GRADING, "copied from %s" % source
    if source.stat().st_mtime > LOCAL_GRADING.stat().st_mtime:
        shutil.copy2(source, LOCAL_GRADING)
        return LOCAL_GRADING, "updated from %s" % source
    return LOCAL_GRADING, "local copy already current"


def find_grading(explicit):
    """First existing grading file, or a clear error naming everywhere we looked."""
    if explicit:
        path = Path(explicit).expanduser()
        if not path.is_file():
            raise OmitError("grading file not found: %s" % path)
        return path
    for candidate in GRADING_CANDIDATES:
        if candidate.is_file():
            return candidate
    raise OmitError(
        "grading.txt not found. Looked in:\n"
        + "\n".join("  %s" % c for c in GRADING_CANDIDATES)
        + "\nCopy grading.txt beside this script, or pass --grading <path>.")


def parse_grading(path, threshold):
    """Return (below, unscored, total) from grading.txt.

    grading.txt is fixed-width text: ranked rows are
    'rank model score runs answers no-answer min max', and the unscored rows are
    '- model n/a runs answers no-answer'. Splitting on whitespace is enough because model
    names never contain spaces.
    """
    if not path.is_file():
        raise OmitError("grading file not found: %s" % path)

    below = {}
    unscored = {}
    scored_models = set()
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        fields = line.split()
        if len(fields) >= 8 and (fields[0].isdigit() or fields[0] == "-"):
            model, score = fields[1], fields[2]
            if score.replace(".", "", 1).isdigit():
                scored_models.add(model)
                value = float(score)
                if value < threshold:
                    below[model] = value
            elif score.lower() == "n/a":
                unscored[model] = 0.0
        elif len(fields) == 6 and fields[0] == "-" and fields[2].lower() == "n/a":
            unscored[fields[1]] = 0.0
    return below, unscored, len(scored_models)


def write_list(path, models, threshold, installed):
    """Merge the new names into the existing list and keep every earlier name.

    The file is a cumulative blocklist: a model that was ever below the threshold stays listed,
    so a later grading run that does not mention it cannot quietly drop it and let it back in.
    """
    existing = read_list(path) if path.is_file() else []
    merged = sorted(set(existing) | set(models), key=str.lower)
    added = [name for name in merged if name not in set(existing)]

    header = [
        "# Models below the grading threshold - cumulative, do not reinstall these.",
        "# Generated by remove-low-scoring-models.py. Earlier names are kept when the",
        "# grading changes, so this file only ever grows; edit it by hand to drop one.",
        "# Scores are in grading.txt. Blank lines and '#' lines are ignored.",
        "",
    ]
    text = "\n".join(header + merged) + "\n"

    changed = True
    if path.is_file():
        changed = path.read_text(encoding="utf-8", errors="replace") != text
    if changed:
        path.write_text(text, encoding="utf-8", newline="\n")
    return added, merged, changed


TIER_LISTS = ("models-large.txt", "models-small.txt", "models-tiny.txt")


def normalized(name):
    """Comparison key: ':latest' ignored, lowercased, leading spreadsheet quote dropped."""
    text = str(name or "").strip()
    if text.startswith("'"):
        text = text[1:]
    text = text.lower()
    return text[:-len(":latest")] if text.endswith(":latest") else text


def prune_tier_lists(folder, omitted, dry_run=False):
    """Delete omitted models from the tier lists, keeping every other line and the order."""
    report = []
    keys = {normalized(name) for name in omitted}
    for name in TIER_LISTS:
        path = folder / name
        if not path.is_file():
            report.append((name, None, None))
            continue
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        kept = []
        removed = 0
        for line in lines:
            entry = normalized(line.split("#", 1)[0])
            if entry and entry in keys:
                removed += 1
            else:
                kept.append(line)
        if removed and not dry_run:
            path.write_text("\n".join(kept) + "\n", encoding="utf-8", newline="\n")
        report.append((name, removed, len(kept)))
    return report


def read_list(path):
    names = []
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        text = line.split("#", 1)[0].strip()
        if text:
            names.append(text)
    return names


def ask_mode(threshold):
    """Ask what to remove. Empty means list only; returns list/low/all/quit."""
    print("")
    print("What should I remove?")
    print("  [Enter]  nothing - write omit-models.txt only")
    print("  low      - every model scoring below %.0f (asks y/N)" % threshold)
    print("  all      - the same plus every model with no usable answer")
    sys.stdout.write("> ")
    sys.stdout.flush()
    answer = sys.stdin.readline()
    if answer == "":
        return "quit"
    choice = answer.strip().lower()
    if choice == "":
        return "list"
    if choice in ("low", "l"):
        return "low"
    if choice in ("all", "a"):
        return "all"
    if choice in ("q", "quit"):
        return "quit"
    print("'%s' is not one of the choices." % choice)
    return "quit"


def confirm(question):
    sys.stdout.write("%s [y/N]: " % question)
    sys.stdout.flush()
    answer = sys.stdin.readline()
    if not answer:
        return False
    return answer.strip().lower() in ("y", "yes")


def remove(api, names, yes):
    present = set(installed_models(api))
    targets = [n for n in names if n in present]
    missing = [n for n in names if n not in present]
    print("")
    print("Installed and below threshold : %d" % len(targets))
    print("Listed but not installed      : %d" % len(missing))
    for name in targets:
        print("  %s" % name)
    if not targets:
        if names:
            print("Nothing to remove: all %d listed model(s) are already uninstalled." % len(names))
            print("They stay in omit-models.txt so the pull pipeline keeps skipping them.")
        else:
            print("Nothing to remove: the list is empty.")
        return 0, False
    if not yes and not confirm("Remove these %d model(s) from Ollama?" % len(targets)):
        print("Cancelled. Nothing removed.")
        return 0, False

    failed = 0
    for name in targets:
        try:
            http_json("%s/api/delete" % api, method="DELETE", payload={"model": name})
        except OmitError as problem:
            print("  FAILED  %-40s %s" % (name, problem))
            failed += 1
            continue
        if name in set(installed_models(api)):
            print("  FAILED  %-40s still present after delete" % name)
            failed += 1
        else:
            print("  removed %s" % name)
    print("")
    print("Removed %d, failed %d." % (len(targets) - failed, failed))
    return (1 if failed else 0), True


def main(argv=None):
    parser = argparse.ArgumentParser(
        prog="remove-low-scoring-models.py",
        description="List and optionally uninstall Ollama models scoring below a threshold.")
    parser.add_argument("--grading", default="",
                        help="grading.txt to read (default: first found beside this script, "
                             "in results/, or in the results worktree)")
    parser.add_argument("--no-prune", action="store_true",
                        help="do not remove omitted models from the tier lists")
    parser.add_argument("--no-sync", action="store_true",
                        help="do not refresh the local grading.txt copy from the worktree")
    parser.add_argument("--out", default=str(DEFAULT_OUT),
                        help="omit-models.txt to write (default: %s)" % DEFAULT_OUT)
    parser.add_argument("--threshold", type=float, default=70.0,
                        help="score below which a model is omitted (default 70)")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default http://127.0.0.1:11434)")
    parser.add_argument("--allow-remote", action="store_true",
                        help="permit a non-loopback --api")
    parser.add_argument("--include-ungraded", action="store_true",
                        help="also list models that produced no usable answer")
    parser.add_argument("--remove", action="store_true",
                        help="uninstall the listed models after confirmation")
    parser.add_argument("--yes", action="store_true", help="skip the confirmation prompt")
    parser.add_argument("--interactive", action="store_true",
                        help="ask what to remove even when stdin is not a terminal")
    parser.add_argument("--dry-run", action="store_true",
                        help="write the list but never remove (default)")
    args = parser.parse_args(argv)

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        if args.grading:
            grading = find_grading(args.grading)
            grading_note = "explicit --grading path"
        else:
            grading, grading_note = sync_grading(not args.no_sync)
        out = Path(args.out).expanduser()

        below, unscored, total = parse_grading(grading, args.threshold)
        if not below and not unscored:
            raise OmitError("no scored models found in %s - is that the right file?" % grading)

        do_remove = args.remove
        include_ungraded = args.include_ungraded

        if (not args.remove and not args.dry_run and not args.yes
                and (sys.stdin.isatty() or args.interactive)):
            choice = ask_mode(args.threshold)
            if choice == "quit":
                print("Nothing done.")
                return 0
            if choice == "low":
                do_remove = True
            elif choice == "all":
                do_remove = True
                include_ungraded = True

        try:
            installed = set(installed_models(api))
        except OmitError as problem:
            print("warning: could not read /api/tags (%s); the list is still written" % problem)
            installed = set()

        scope = dict(below)
        if include_ungraded:
            for name in unscored:
                scope.setdefault(name, 0.0)

        out.parent.mkdir(parents=True, exist_ok=True)
        added, merged, changed = write_list(out, below, args.threshold, installed)

        print("Grading file : %s" % grading)
        print("             : %s" % grading_note)
        print("Models scored: %d" % total)
        print("Below %.0f      : %d this run" % (args.threshold, len(below)))
        print("No usable answer: %d%s"
              % (len(unscored), "" if include_ungraded else " (not listed; use 'all' or --include-ungraded)"))
        print("Of the below-threshold models, installed now: %d"
              % len([n for n in below if n in installed]))
        print("List now     : %d names (%d new, %d kept from earlier runs)%s"
              % (len(merged), len(added), len(merged) - len(added),
                 "" if changed else ", file unchanged"))
        print("Written      : %s" % out)

        if not args.no_prune:
            tier = prune_tier_lists(SCRIPT_DIR, merged, dry_run=args.dry_run)
            parts = []
            for name, removed, left in tier:
                if removed is None:
                    parts.append("%s missing" % name)
                elif removed:
                    parts.append("%s -%d (now %d)" % (name, removed, left))
                else:
                    parts.append("%s clean" % name)
            print("Tier lists   : %s" % "; ".join(parts))

        if do_remove and not args.dry_run:
            targets = sorted(scope, key=str.lower)
            code, performed = remove(api, targets, args.yes)
            if performed and include_ungraded and unscored:
                write_list(out, scope, args.threshold, installed)
                print("omit-models.txt now also lists the %d never-answered model(s)."
                      % len(unscored))
            return code

        print("")
        print("Nothing removed. Re-run and answer 'low' or 'all', or pass --remove.")
        return 0
    except OmitError as problem:
        print("remove-low-scoring-models: %s" % problem, file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        print("\nCancelled.", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
