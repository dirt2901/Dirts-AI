#!/usr/bin/env python3
"""Add the newly installed models to the large/small/tiny model lists.

Reads new-models-installed.txt (written by load-ollama-new-models) and appends
each model to:
    models-large.txt   every new model
    models-small.txt   only models smaller than 14B
    models-tiny.txt    only models smaller than 9B

It also asks Ollama what it actually has - the installed inventory plus anything
currently loaded. Every model in models-to-install.txt that Ollama reports is
added even when the loader never recorded it, so a load error cannot leave a
working model out of the lists. Selected names that are not present are printed
as notes, not failures.

Names already in a list are not added again (":latest" is ignored when
comparing), and duplicate entries a list already holds - from an older run or
an older version of this script - are removed, keeping the first occurrence
and leaving comments and blank lines alone. Parameter sizes come from the
local Ollama inventory when it is reachable, then from the size-ranked
spreadsheet, then from the model name itself (e.g. "qwen3:8b"); a model whose
size cannot be determined is added to the large list only, with a warning.

Usage:
    python3 update-model-lists.py
    python3 update-model-lists.py --dry-run
    python3 update-model-lists.py --in new-models-installed.txt

Launchers for each platform:
    update-model-lists.bat / .sh / .mac
"""
import argparse
import csv
import ipaddress
import json
import re
import sys
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
SMALL_LIMIT = 14e9
TINY_LIMIT = 9e9


class ListError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise ListError("Invalid --api value '%s'. Expected a full URL such as "
                        "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise ListError("Invalid --api scheme '%s'. Only http and https are "
                        "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise ListError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise ListError("Refusing a non-loopback endpoint '%s'. Pass "
                        "--allow-remote to override deliberately." % text)
    shown = "[%s]" % host if ":" in host else host
    netloc = shown if uri.port is None else "%s:%d" % (shown, uri.port)
    return "%s://%s" % (uri.scheme.lower(), netloc)


def http_json(url, timeout=20):
    req = request.Request(url, headers={"Accept": "application/json"})
    try:
        with OPENER.open(req, timeout=timeout) as response:
            return json.loads(response.read().decode("utf-8"))
    except error.HTTPError as exc:
        raise ListError("HTTP %s %s" % (exc.code, exc.reason)) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise ListError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise ListError("the answer from %s was not JSON" % url) from None


def installed_inventory(api):
    """(all installed names, name -> parameter_size text) from /api/tags."""
    payload = http_json(api + "/api/tags")
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise ListError("the inventory answer is malformed")
    names = []
    sizes = {}
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise ListError("the inventory answer has a malformed entry")
        names.append(entry["name"])
        details = entry.get("details") or {}
        size = str(details.get("parameter_size") or "").strip()
        if size:
            sizes[entry["name"]] = size
    return names, sizes


def resident_models(api):
    """Names currently loaded, from /api/ps."""
    payload = http_json(api + "/api/ps", timeout=10)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise ListError("the residency answer is malformed")
    names = []
    for entry in payload["models"]:
        if isinstance(entry, dict) and isinstance(entry.get("name"), str):
            names.append(entry["name"])
    return names


def resolve_installed(candidate, installed):
    want = candidate.strip().lower()
    for name in installed:
        if name.lower() == want:
            return name
    base = want[:-len(":latest")] if want.endswith(":latest") else want
    for name in installed:
        name_base = name.lower()
        if name_base.endswith(":latest"):
            name_base = name_base[:-len(":latest")]
        if name_base == base:
            return name
    return None


PARAM_RE = re.compile(r'(?<![0-9.])(\d+(?:\.\d+)?)([bm])(?![a-z0-9])', re.IGNORECASE)


def parse_params(text):
    """'8.0B' -> 8e9, '494.03M' -> 494.03e6, anything else -> None."""
    if not text:
        return None
    match = PARAM_RE.fullmatch(text.strip())
    if not match:
        return None
    value = float(match.group(1))
    return value * (1e9 if match.group(2).lower() == "b" else 1e6)


def params_from_name(name):
    suffix = name.split(":", 1)[1] if ":" in name else name
    match = PARAM_RE.search(suffix)
    if not match:
        return None
    return float(match.group(1)) * (1e9 if match.group(2).lower() == "b" else 1e6)


def read_sheet_sizes(path):
    sizes = {}
    if not path.is_file():
        return sizes
    with path.open(newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            model = (row.get("model") or "").strip()
            weights = (row.get("weights") or "").strip()
            if model and weights and weights.lower() != "unknown":
                sizes[model] = weights
    return sizes


def read_list(path):
    if not path.is_file():
        return []
    lines = []
    for line in path.read_text(encoding="utf-8").splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            lines.append(name)
    return lines


def normalized(name):
    name = name.strip().lower()
    return name[:-len(":latest")] if name.endswith(":latest") else name


def line_name(line):
    return line.split("#", 1)[0].strip()


def dedupe_lines(lines):
    """(kept lines, duplicates dropped) - the first occurrence of a model wins.

    Comment and blank lines are kept as they are; only a repeated model name is
    dropped, comparing without ":latest" so "x" and "x:latest" count as one.
    """
    kept = []
    seen = set()
    dropped = 0
    for line in lines:
        name = line_name(line)
        if name:
            key = normalized(name)
            if key in seen:
                dropped += 1
                continue
            seen.add(key)
        kept.append(line)
    return kept, dropped


def append_new(path, names, write=True):
    """Append names to a list file and tidy duplicates already in it.

    Returns (added, duplicates dropped). Existing comment and blank lines are
    preserved, the first occurrence of each model wins, and the file is only
    rewritten when its content would actually change. With write=False nothing
    is written, so a dry run can report the same numbers.
    """
    original = path.read_text(encoding="utf-8") if path.is_file() else ""
    kept, dropped = dedupe_lines(original.splitlines())
    present = {normalized(line_name(line)) for line in kept if line_name(line)}
    added = []
    for name in names:
        key = normalized(name)
        if key in present:
            continue
        present.add(key)
        added.append(name)
    lines = kept + added
    text = "\n".join(lines) + ("\n" if lines else "")
    if write and text != original:
        path.write_text(text, encoding="utf-8", newline="\n")
    return len(added), dropped


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Add the newly installed models to the large/small/tiny "
                    "model lists (small < 14B, tiny < 9B).")
    parser.add_argument("--in", dest="source", default="new-models-installed.txt",
                        help="models to add; relative paths resolve next to this "
                             "script (default: %(default)s).")
    parser.add_argument("--large", default="models-large.txt", help="every model")
    parser.add_argument("--small", default="models-small.txt", help="models < 14B")
    parser.add_argument("--tiny", default="models-tiny.txt", help="models < 9B")
    parser.add_argument("--selected", default="models-to-install.txt",
                        help="the models this run tried to install; any of them "
                             "that Ollama actually has are added too, so a load "
                             "error cannot leave one out (default: %(default)s).")
    parser.add_argument("--sizes", default=str(Path("results") / "ollama-models-by-size.csv"),
                        help="fallback size source (default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL for parameter sizes (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show what would be added, write nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    selected_path = Path(args.selected)
    if not selected_path.is_absolute():
        selected_path = SCRIPT_DIR / selected_path
    recorded = read_list(source) if source.is_file() else []
    selected = read_list(selected_path) if selected_path.is_file() else []
    if not source.is_file():
        print("note: %s not found; using what Ollama actually has." % source.name,
              file=sys.stderr)

    # What Ollama really has, not just what the loader managed to record.
    sizes = {}
    actual = []
    have_api = False
    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        actual, sizes = installed_inventory(api)
        try:
            # Anything currently loaded counts as present too, even if the
            # inventory read missed it.
            for name in resident_models(api):
                if name not in actual:
                    actual.append(name)
        except ListError:
            pass
        have_api = True
    except ListError as exc:
        print("warning: could not read the model inventory from %s (%s); using "
              "only the installed list and the spreadsheet" % (args.api, exc),
              file=sys.stderr)

    new_models = []
    seen = set()
    for model in recorded:
        key = normalized(model)
        if key not in seen:
            seen.add(key)
            new_models.append(model)
    missing = []
    if have_api:
        for model in selected:
            if resolve_installed(model, actual):
                key = normalized(model)
                if key not in seen:
                    seen.add(key)
                    new_models.append(model)
            elif normalized(model) not in seen:
                missing.append(model)

    if not new_models:
        print("Nothing to add: no selected model is installed yet.")
        for model in missing[:10]:
            print("  not installed: %s" % model, file=sys.stderr)
        if len(missing) > 10:
            print("  ... and %d more not installed" % (len(missing) - 10),
                  file=sys.stderr)
        # Fall through: a list can still hold duplicate entries from an older
        # run, and those are tidied even when there is nothing new to add.
    sheet = read_sheet_sizes(Path(args.sizes) if Path(args.sizes).is_absolute()
                             else SCRIPT_DIR / args.sizes)
    for name, weights in sheet.items():
        sizes.setdefault(name, weights)

    def parameter_size(model):
        resolved = resolve_installed(model, size_keys)
        for name in (resolved, model):
            if name and parse_params(sizes.get(name, "")) is not None:
                return parse_params(sizes[name])
        return params_from_name(model)

    large_path = SCRIPT_DIR / args.large
    small_path = SCRIPT_DIR / args.small
    tiny_path = SCRIPT_DIR / args.tiny
    existing = {
        "large": {normalized(name) for name in read_list(large_path)},
        "small": {normalized(name) for name in read_list(small_path)},
        "tiny": {normalized(name) for name in read_list(tiny_path)},
    }

    to_large, to_small, to_tiny = [], [], []
    unknown = []
    size_keys = list(sizes)
    for model in new_models:
        key = normalized(model)
        size = parameter_size(model)
        if key not in existing["large"]:
            to_large.append(model)
            existing["large"].add(key)
        if size is None:
            unknown.append(model)
            continue
        if size < SMALL_LIMIT and key not in existing["small"]:
            to_small.append(model)
            existing["small"].add(key)
        if size < TINY_LIMIT and key not in existing["tiny"]:
            to_tiny.append(model)
            existing["tiny"].add(key)

    dropped_total = 0
    for path, names in ((large_path, to_large), (small_path, to_small),
                        (tiny_path, to_tiny)):
        try:
            _added, dropped = append_new(path, names, write=not args.dry_run)
        except OSError as exc:
            print("error: cannot write %s: %s" % (path, exc), file=sys.stderr)
            return 1
        dropped_total += dropped
    if args.dry_run:
        print("(dry run - nothing written)")

    print("New models       : %d" % len(new_models))
    print("models-large.txt : +%d  (< 14B not required)" % len(to_large))
    print("models-small.txt : +%d  (only models < 14B)" % len(to_small))
    print("models-tiny.txt  : +%d  (only models < 9B)" % len(to_tiny))
    if dropped_total:
        print("Duplicates removed : %d (first occurrence kept)%s"
              % (dropped_total, " - dry run" if args.dry_run else ""))
    if missing:
        print("Not installed    : %d (noted, not added)" % len(missing),
              file=sys.stderr)
        for model in missing[:10]:
            print("  %s" % model, file=sys.stderr)
        if len(missing) > 10:
            print("  ... and %d more" % (len(missing) - 10), file=sys.stderr)
    if unknown:
        print("warning: no parameter size for %d model(s); added to large only: %s"
              % (len(unknown), ", ".join(unknown)), file=sys.stderr)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
