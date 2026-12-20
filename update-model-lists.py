#!/usr/bin/env python3
"""Append the verified-loaded models to the large/small/tiny model lists, then
prune the lists to what Ollama has installed.

Reads new-models-loaded.txt (written by pull-ollama-models.py as each model
passes its load check) and appends each new name to:
    models-large.txt   every loaded model
    models-small.txt   only models under 17B parameters
    models-tiny.txt    only models under 10B parameters

After the append, every list is pruned against the installed inventory
(/api/tags): any existing entry whose name is not installed in Ollama is
removed, so the tiers stay in step with what is actually loaded there.
Matching is case-insensitive and ignores a trailing ":latest", the same rule
used for duplicates. Comments, blank lines and the order of surviving entries
are kept. If the inventory cannot be read, pruning is skipped with a warning -
the lists are never emptied on an unverified inventory.

A model's parameter size comes from Ollama's own inventory
(details.parameter_size in /api/tags) when the server is reachable, then from
the catalog spreadsheet (catalogs/ollama-models.csv), then from the model name
itself (e.g. "qwen3:8b"). A model whose size cannot be determined goes to the
large list only, with a warning - guessing a tier from a name fragment is not
safe. Names already in a list are not added again (":latest" is ignored when
comparing), and duplicate entries a list already holds are tidied away,
keeping the first occurrence and leaving comments and blank lines alone.

Once a model has been filed, its name is cleared from the loaded record:
the record is rewritten with only the names that did not load (entries the
inventory cannot resolve to an installed model). Those stay for the next
pull run; verified-loaded models are in the tier lists now and leave the
record. When the inventory cannot be read at all, sizes fall back as above
and every appended name is cleared.

Usage:
    python3 update-model-lists.py
    python3 update-model-lists.py --dry-run
    python3 update-model-lists.py --in new-models-loaded.txt

Launchers for each platform:
    update-model-lists.bat / .sh / .mac
"""
import argparse
import csv
import ipaddress
import json
import re
import sys
from decimal import Decimal, InvalidOperation
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
SMALL_LIMIT = Decimal(17_000_000_000)
TINY_LIMIT = Decimal(10_000_000_000)
PARAM_RE = re.compile(r'(?<![0-9.])(\d+(?:\.\d+)?)([bm])(?![a-z0-9])', re.IGNORECASE)


class ListsError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise ListsError("Invalid --api value '%s'. Expected a full URL such as "
                         "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise ListsError("Invalid --api scheme '%s'. Only http and https are "
                         "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise ListsError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise ListsError("Refusing a non-loopback endpoint '%s'. Pass "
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
        raise ListsError("HTTP %s %s from %s" % (exc.code, exc.reason, url)) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise ListsError("cannot reach %s: %s" % (url, exc)) from None
    except ValueError:
        raise ListsError("the answer from %s was not JSON" % url) from None


def installed_inventory(api):
    """(installed names, name -> parameter_size text) from /api/tags."""
    payload = http_json(api + "/api/tags")
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise ListsError("the inventory answer is malformed")
    names = []
    sizes = {}
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise ListsError("the inventory answer has a malformed entry")
        names.append(entry["name"])
        details = entry.get("details") or {}
        size = str(details.get("parameter_size") or "").strip()
        if size:
            sizes[entry["name"]] = size
    return names, sizes


def normalized(name):
    text = str(name or "").strip()
    if text.startswith("'"):
        text = text[1:]
    text = text.lower()
    return text[:-len(":latest")] if text.endswith(":latest") else text


def base_name(name):
    return normalized(name)


def resolve_installed(candidate, installed):
    want = candidate.strip().lower()
    for name in installed:
        if name.lower() == want:
            return name
    base = base_name(want)
    for name in installed:
        if base_name(name) == base:
            return name
    return None


def parse_params(text):
    """'8.2B' -> Decimal(8.2e9), '494.03M' -> Decimal(494.03e6), else None."""
    if not text:
        return None
    match = PARAM_RE.fullmatch(str(text).strip())
    if not match:
        return None
    try:
        value = Decimal(match.group(1))
    except InvalidOperation:
        return None
    return value * (Decimal(1_000_000_000) if match.group(2).lower() == "b"
                    else Decimal(1_000_000))


def params_from_name(name):
    """Parameter count guessed from a tag suffix like ':8b' (last resort)."""
    suffix = str(name).split(":", 1)[1] if ":" in str(name) else str(name)
    match = PARAM_RE.search(suffix)
    if not match:
        return None
    try:
        value = Decimal(match.group(1))
    except InvalidOperation:
        return None
    return value * (Decimal(1_000_000_000) if match.group(2).lower() == "b"
                    else Decimal(1_000_000))


def read_sheet_sizes(path):
    """Normalized model -> parameter_size text from the catalog spreadsheet."""
    sizes = {}
    if not path.is_file():
        return sizes
    try:
        handle = path.open(newline="", encoding="utf-8")
    except OSError as exc:
        print("note: could not read %s (%s); ignoring it" % (path, exc), file=sys.stderr)
        return sizes
    with handle:
        reader = csv.DictReader(handle)
        if not reader.fieldnames or "model" not in reader.fieldnames \
                or "parameter_size" not in reader.fieldnames:
            print("note: %s has no model/parameter_size columns; ignoring it" % path,
                  file=sys.stderr)
            return sizes
        for row in reader:
            model = (row.get("model") or "").strip()
            weights = (row.get("parameter_size") or "").strip()
            if model and weights and weights.lower() != "unknown":
                sizes.setdefault(normalized(model), weights)
    return sizes


def read_list(path, required=False):
    """Model names from a list file ('#' comments); [] when absent."""
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        if required:
            raise ListsError("%s not found. Run pull-ollama-models.py first to "
                             "build it." % path) from None
        return []
    except OSError as exc:
        raise ListsError("cannot read %s: %s" % (path, exc)) from None
    names = []
    seen = set()
    for line in text.splitlines():
        name = line.split("#", 1)[0].strip()
        if name and normalized(name) not in seen:
            seen.add(normalized(name))
            names.append(name)
    return names


def line_name(line):
    return line.split("#", 1)[0].strip()


def dedupe_lines(lines):
    """Keep the first occurrence of each model; comments/blanks stay."""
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


def prune_lines(lines, installed_keys):
    """Drop model lines whose normalized name is not in installed_keys.

    Comments and blank lines are kept; order is preserved.
    Returns (kept_lines, removed_names).
    """
    kept = []
    removed = []
    for line in lines:
        name = line_name(line)
        if name and normalized(name) not in installed_keys:
            removed.append(name)
            continue
        kept.append(line)
    return kept, removed


def update_list(path, names, installed_keys=None, write=True):
    """Append names not already listed, tidy duplicates, prune unloaded models.

    installed_keys is the set of normalized installed names, or None to skip
    pruning (for example when the Ollama inventory could not be read).
    Returns (added_count, dropped_count, removed_names).
    """
    original = path.read_text(encoding="utf-8") if path.is_file() else ""
    kept, dropped = dedupe_lines(original.splitlines())
    present = {normalized(line_name(line)) for line in kept if line_name(line)}
    added = []
    for name in names:
        key = normalized(name)
        if not key or key in present:
            continue
        present.add(key)
        added.append(name)
    lines = kept + added
    removed = []
    if installed_keys is not None:
        lines, removed = prune_lines(lines, installed_keys)
    text = "\n".join(lines) + ("\n" if lines else "")
    if write and text != original:
        path.write_text(text, encoding="utf-8", newline="\n")
    return len(added), dropped, removed


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Append the verified-loaded models to models-large.txt "
                    "(all), models-small.txt (<17B) and models-tiny.txt (<10B), "
                    "then prune each list to the models installed in Ollama.")
    parser.add_argument("--in", dest="source", default="new-models-loaded.txt",
                        help="verified-loaded models; relative paths resolve "
                             "next to this script (default: %(default)s).")
    parser.add_argument("--large", default="models-large.txt", help="every model")
    parser.add_argument("--small", default="models-small.txt", help="models < 17B")
    parser.add_argument("--tiny", default="models-tiny.txt", help="models < 10B")
    parser.add_argument("--sizes", default=str(Path("catalogs") / "ollama-models.csv"),
                        help="catalog spreadsheet used when Ollama reports no "
                             "parameter size (default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL for the installed inventory "
                             "(sizes and list pruning) (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show what would be added and pruned, write nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    large_path = Path(args.large)
    if not large_path.is_absolute():
        large_path = SCRIPT_DIR / large_path
    small_path = Path(args.small)
    if not small_path.is_absolute():
        small_path = SCRIPT_DIR / small_path
    tiny_path = Path(args.tiny)
    if not tiny_path.is_absolute():
        tiny_path = SCRIPT_DIR / tiny_path
    sizes_path = Path(args.sizes)
    if not sizes_path.is_absolute():
        sizes_path = SCRIPT_DIR / sizes_path

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
    except ListsError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 2

    try:
        requested = read_list(source, required=True)
    except ListsError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1
    if not requested:
        print("Nothing to add: %s has no model names yet." % source.name)
        # Still fall through: existing lists may hold duplicates to tidy.

    installed = []
    inventory_sizes = {}
    have_inventory = False
    try:
        installed, inventory_sizes = installed_inventory(api)
        have_inventory = True
    except ListsError as exc:
        print("warning: could not read the model inventory from %s (%s); using "
              "the spreadsheet and tag names for sizes and skipping list pruning"
              % (args.api, exc), file=sys.stderr)
    installed_keys = ({normalized(name) for name in installed}
                      if have_inventory else None)
    sheet_sizes = read_sheet_sizes(sizes_path)
    inventory_by_key = {}
    for name, size_text in inventory_sizes.items():
        inventory_by_key.setdefault(normalized(name), size_text)

    def parameter_size(model, resolved):
        for candidate in (resolved, model):
            if candidate and candidate in inventory_sizes:
                parsed = parse_params(inventory_sizes[candidate])
                if parsed is not None:
                    return parsed
        key = normalized(resolved or model)
        if key in inventory_by_key:
            parsed = parse_params(inventory_by_key[key])
            if parsed is not None:
                return parsed
        if key in sheet_sizes:
            parsed = parse_params(sheet_sizes[key])
            if parsed is not None:
                return parsed
        return params_from_name(resolved or model)

    to_large, to_small, to_tiny = [], [], []
    unknown = []
    pending = []   # did not load (not installed): kept in the loaded record
    for model in requested:
        resolved = resolve_installed(model, installed) if have_inventory else None
        if have_inventory and resolved is None:
            pending.append(model)
            continue
        display = resolved or model
        size = parameter_size(model, resolved)
        to_large.append(display)
        if size is None:
            unknown.append(display)
            continue
        if size < SMALL_LIMIT:
            to_small.append(display)
        if size < TINY_LIMIT:
            to_tiny.append(display)

    dropped_total = 0
    added_counts = {}
    pruned_counts = {}
    pruned_total = 0
    for label, path, names in (("large", large_path, to_large),
                               ("small", small_path, to_small),
                               ("tiny", tiny_path, to_tiny)):
        try:
            added, dropped, removed = update_list(
                path, names, installed_keys=installed_keys,
                write=not args.dry_run)
        except OSError as exc:
            print("error: cannot write %s: %s" % (path, exc), file=sys.stderr)
            return 1
        added_counts[label] = added
        pruned_counts[label] = len(removed)
        pruned_total += len(removed)
        dropped_total += dropped

    cleared = len(requested) - len(pending)
    if not args.dry_run and requested:
        # Filed models leave the record; only did-not-load names remain.
        try:
            source.write_text("".join(name + "\n" for name in pending),
                              encoding="utf-8", newline="\n")
        except OSError as exc:
            print("error: cannot rewrite %s (%s); the tier lists were updated "
                  "but the loaded record was not cleared" % (source, exc),
                  file=sys.stderr)
            return 1

    print("Loaded models    : %d" % len(requested))
    print("models-large.txt : +%d  (every model)" % added_counts["large"])
    print("models-small.txt : +%d  (only models < 17B)" % added_counts["small"])
    print("models-tiny.txt  : +%d  (only models < 10B)" % added_counts["tiny"])
    if installed_keys is not None:
        print("Pruned not loaded: %d removed (large %d, small %d, tiny %d)%s"
              % (pruned_total, pruned_counts["large"], pruned_counts["small"],
                 pruned_counts["tiny"], " - dry run" if args.dry_run else ""))
    else:
        print("Pruned not loaded: skipped (Ollama inventory unavailable)")
    if dropped_total:
        print("Duplicates removed : %d (first occurrence kept)%s"
              % (dropped_total, " - dry run" if args.dry_run else ""))
    print("Loaded record    : -%d cleared, %d kept (did not load)%s"
          % (cleared, len(pending), " - dry run" if args.dry_run else ""))
    if args.dry_run:
        print("(dry run - nothing written)")
    if unknown:
        print("warning: no parameter size for %d model(s); added to large only: %s"
              % (len(unknown), ", ".join(unknown)), file=sys.stderr)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
