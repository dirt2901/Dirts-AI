#!/usr/bin/env python3
"""Interactively remove installed models larger than a parameter boundary.

Asks for the boundary in parameters - "7b" or "7" for 7 billion, "500m" for
500 million - then lists every installed model above it with its size, asks
for confirmation, and uninstalls the confirmed models.

Each model's size comes from what Ollama itself reports
(details.parameter_size in /api/tags), then from the catalog spreadsheet
(catalogs/ollama-models.csv, its parameter_size column). A model whose size is
still unknown is kept: guessing from a tag is not a safe reason to delete it,
so it is listed as kept and left alone.

Nothing is removed before you confirm; --yes skips the question and --dry-run
only shows the list. Every removal is verified against /api/tags, and a delete
that fails is reported while the rest continue (exit code 1 if any failed).

Usage:
    python3 remove-model-bloat.py            # asks for the boundary, then confirms
    python3 remove-model-bloat.py 7b
    python3 remove-model-bloat.py 7b --dry-run
    python3 remove-model-bloat.py 7 --yes
    python3 remove-model-bloat.py --api http://127.0.0.1:11434

Launchers for each platform:
    remove-model-bloat.bat / .sh / .mac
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
SHEET = Path("catalogs") / "ollama-models.csv"
LIST_CAP = 40


class BloatError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise BloatError("Invalid --api value '%s'. Expected a full URL such as "
                         "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise BloatError("Invalid --api scheme '%s'. Only http and https are "
                         "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise BloatError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise BloatError("Refusing a non-loopback endpoint '%s'. Pass "
                         "--allow-remote to override deliberately." % text)
    shown = "[%s]" % host if ":" in host else host
    netloc = shown if uri.port is None else "%s:%d" % (shown, uri.port)
    return "%s://%s" % (uri.scheme.lower(), netloc)


def http_json(url, *, method="GET", body=None, timeout=120, allow_empty=False):
    data = None
    headers = {"Accept": "application/json"}
    if body is not None:
        data = json.dumps(body).encode("utf-8")
        headers["Content-Type"] = "application/json"
    req = request.Request(url, data=data, headers=headers, method=method)
    try:
        with OPENER.open(req, timeout=timeout) as response:
            raw = response.read()
            if not raw.strip():
                # Ollama answers a successful DELETE /api/delete with an empty
                # 200 body, so an empty reply is only an error when the caller
                # expected one.
                if allow_empty:
                    return {}
                raise BloatError("the response from %s was empty" % url)
            return json.loads(raw.decode("utf-8"))
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise BloatError(("HTTP %s %s" % (exc.code, exc.reason))
                         + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise BloatError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise BloatError("the response from %s was not JSON" % url) from None


def inventory(api):
    """[{name, params, bytes}] from /api/tags, shape-checked."""
    payload = http_json(api + "/api/tags")
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise BloatError("the inventory answer is malformed")
    models = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise BloatError("the inventory answer has a malformed entry")
        details = entry.get("details") or {}
        size = entry.get("size")
        models.append({
            "name": entry["name"],
            "params": str(details.get("parameter_size") or "").strip(),
            "bytes": int(size) if isinstance(size, (int, float)) else 0,
        })
    return models


PARAM_RE = re.compile(r'(?<![0-9.])(\d+(?:\.\d+)?)([bm])(?![a-z0-9])', re.IGNORECASE)
LIMIT_RE = re.compile(r'(\d+(?:\.\d+)?)\s*([bm]?)', re.IGNORECASE)


def parse_params(text):
    """'8.0B' -> 8e9, '494.03M' -> 494.03e6, anything else -> None."""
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


def parse_limit(text):
    """'7' or '7b' -> 7e9, '500m' -> 5e8. None when the text is not a number."""
    match = LIMIT_RE.fullmatch(str(text or "").strip())
    if not match:
        return None
    try:
        value = Decimal(match.group(1))
    except InvalidOperation:
        return None
    if value <= 0:
        return None
    return value * (Decimal(1_000_000) if match.group(2).lower() == "m"
                    else Decimal(1_000_000_000))


def format_params(value):
    if value >= Decimal(1_000_000_000):
        return "%sB" % format((value / Decimal(1_000_000_000)).normalize(), "f")
    return "%sM" % format((value / Decimal(1_000_000)).normalize(), "f")


def format_gb(count):
    return "%.1f GB" % (count / 1e9)


def read_sheet_sizes(path):
    """model -> parameter_size text from the catalog spreadsheet."""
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
            params = (row.get("parameter_size") or "").strip()
            if model and params and params.lower() != "unknown":
                sizes.setdefault(model, params)
    return sizes


def ask(question):
    try:
        return input(question)
    except EOFError:
        return ""


def ask_limit():
    """Ask for the parameter boundary until one parses; None when cancelled."""
    while True:
        answer = ask("Remove models larger than how many parameters? "
                     "(7b = 7 billion, 500m = million): ")
        text = answer.strip()
        if not text:
            return None
        limit = parse_limit(text)
        if limit is not None:
            return limit
        print("error: '%s' is not a parameter count. Use 7, 7b, 0.5b or 500m."
              % text, file=sys.stderr)


def split_by_limit(models, limit, sheet):
    """(over, under, unknown) - over holds (model, size, source)."""
    over = []
    unknown = []
    under = 0
    for model in models:
        size = parse_params(model["params"])
        source = "model"
        if size is None:
            size = parse_params(sheet.get(model["name"], ""))
            source = "spreadsheet"
        if size is None:
            unknown.append(model["name"])
            continue
        if size > limit:
            over.append((model, size, source))
        else:
            under += 1
    over.sort(key=lambda item: (-item[1], item[0]["name"].lower()))
    return over, under, unknown


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Interactively remove installed Ollama models larger than "
                    "a parameter boundary (7 or 7b = 7 billion, 500m = 500 "
                    "million).")
    parser.add_argument("limit", metavar="LIMIT", nargs="?", default=None,
                        help="largest parameter count to keep, e.g. 7, 7b, "
                             "0.5b, 500m. Leave it out and it is asked for.")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--yes", action="store_true",
                        help="Remove without asking (the list is still printed).")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show what would be removed, delete nothing.")
    parser.add_argument("--sizes", default=str(SHEET),
                        help="catalog spreadsheet used when a model reports no "
                             "parameter size (default: %(default)s).")
    args = parser.parse_args(argv)

    if args.limit is None:
        limit = ask_limit()
        if limit is None:
            print("No boundary given; nothing was removed.")
            return 2
    else:
        limit = parse_limit(args.limit)
        if limit is None:
            print("error: '%s' is not a parameter count. Use a number such as "
                  "7, 7b or 500m." % args.limit, file=sys.stderr)
            return 2
    shown_limit = format_params(limit)

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
        models = inventory(api)
    except BloatError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    sizes_path = Path(args.sizes)
    if not sizes_path.is_absolute():
        sizes_path = SCRIPT_DIR / sizes_path
    sheet = read_sheet_sizes(sizes_path)
    over, under, unknown = split_by_limit(models, limit, sheet)

    print("")
    print("Boundary         : %s (keep %s or smaller)" % (shown_limit, shown_limit))
    print("Installed models : %d" % len(models))
    print("Over the boundary: %d (%s)"
          % (len(over), format_gb(sum(item[0]["bytes"] for item in over))))
    for model, size, source in over[:LIST_CAP]:
        note = "" if source == "model" else "  (size from the spreadsheet)"
        print("  %-40s %8s  %10s%s"
              % (model["name"], format_params(size), format_gb(model["bytes"]), note))
    if len(over) > LIST_CAP:
        print("  ... and %d more" % (len(over) - LIST_CAP))
    print("At or under      : %d" % under)
    if unknown:
        print("Size unknown     : %d (kept: %s)"
              % (len(unknown), ", ".join(unknown[:10])
                 + (" ..." if len(unknown) > 10 else "")))

    if not over:
        print("Nothing to remove: every sized model is %s or smaller." % shown_limit)
        return 0
    if args.dry_run:
        print("(dry run - nothing removed)")
        return 0
    if not args.yes:
        answer = ask("Remove %d model(s) over %s? [y/N] " % (len(over), shown_limit))
        if answer.strip().lower() not in ("y", "yes"):
            print("Nothing removed.")
            return 0

    print("")
    print("Removing %d model(s) over %s..." % (len(over), shown_limit))
    attempted = []
    failures = []
    for model, _size, _source in over:
        try:
            http_json(api + "/api/delete", method="DELETE",
                      body={"model": model["name"]}, allow_empty=True)
        except BloatError as exc:
            # A model that is already gone is not a failure; the check below
            # against /api/tags decides.
            if "HTTP 404" in str(exc):
                attempted.append(model)
                print("  %-40s already gone" % model["name"], flush=True)
                continue
            failures.append((model["name"], str(exc)))
            print("  %-40s FAILED: %s" % (model["name"], exc), flush=True)
        else:
            attempted.append(model)
            print("  %-40s deleted" % model["name"], flush=True)

    removed = []
    try:
        surviving = {entry["name"].lower() for entry in inventory(api)}
    except BloatError as exc:
        print("warning: could not re-read the inventory to confirm the removals "
              "(%s); treat them as unverified" % exc, file=sys.stderr)
        removed = attempted
    else:
        for model in attempted:
            if model["name"].lower() in surviving:
                failures.append((model["name"], "still installed after delete"))
            else:
                removed.append(model)

    print("")
    print("Removed          : %d model(s), %s freed"
          % (len(removed), format_gb(sum(item["bytes"] for item in removed))))
    if unknown:
        print("Kept (no size)   : %d" % len(unknown))
    if failures:
        print("Failed           : %d" % len(failures), file=sys.stderr)
        for name, reason in failures:
            print("  %s: %s" % (name, reason), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Models already deleted stay deleted.",
              file=sys.stderr)
        sys.exit(130)
