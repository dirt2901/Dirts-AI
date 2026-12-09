#!/usr/bin/env python3
"""Uninstall installed models that are larger than a parameter limit.

The limit is a number of parameters: "8" or "8b" means 8 billion, "500m"
means 500 million. Each installed model is measured by the parameter count the
model itself reports (details.parameter_size in /api/tags); when Ollama reports
none, the size-ranked spreadsheet (its weights column) is used. A model whose
size is still unknown is kept: guessing from the name is not a safe reason to
delete anything.

Models strictly larger than the limit are removed with DELETE /api/delete.
Nothing is removed before you confirm the list; --yes skips the question and
--dry-run only shows what would go. A delete that fails is reported and the run
continues with the next model. Every removal is checked against /api/tags
afterwards.

Usage:
    python3 trim-models.py 8
    python3 trim-models.py 8b --dry-run
    python3 trim-models.py 0.5b --yes
    python3 trim-models.py 8 --api http://127.0.0.1:11434
    python3 trim-models.py            # asks for the limit, then asks to confirm

Launchers for each platform:
    trim-models.bat / .sh / .mac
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
SHEET = Path("results") / "ollama-models-by-size.csv"
LIST_CAP = 50


class TrimError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise TrimError("Invalid --api value '%s'. Expected a full URL such as "
                        "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise TrimError("Invalid --api scheme '%s'. Only http and https are "
                        "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise TrimError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise TrimError("Refusing a non-loopback endpoint '%s'. Pass "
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
                raise TrimError("the response from %s was empty" % url)
            return json.loads(raw.decode("utf-8"))
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise TrimError(("HTTP %s %s" % (exc.code, exc.reason))
                        + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise TrimError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise TrimError("the response from %s was not JSON" % url) from None


def inventory(api):
    """[{name, params, bytes}] from /api/tags, shape-checked."""
    payload = http_json(api + "/api/tags")
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise TrimError("the inventory answer is malformed")
    models = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise TrimError("the inventory answer has a malformed entry")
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
    match = PARAM_RE.fullmatch(text.strip())
    if not match:
        return None
    value = float(match.group(1))
    return value * (1e9 if match.group(2).lower() == "b" else 1e6)


def parse_limit(text):
    """'8' or '8b' -> 8e9, '500m' -> 5e8. None when the text is not a number."""
    match = LIMIT_RE.fullmatch((text or "").strip())
    if not match:
        return None
    value = float(match.group(1))
    unit = match.group(2).lower()
    if value <= 0:
        return None
    return value * (1e6 if unit == "m" else 1e9)


def format_params(value):
    if value >= 1e9:
        return "%gB" % (value / 1e9)
    return "%gM" % (value / 1e6)


def format_gb(count):
    return "%.1f GB" % (count / 1e9)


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


def ask(question):
    try:
        return input(question)
    except EOFError:
        return ""


def ask_limit():
    """Ask for a parameter limit until one parses; None when cancelled."""
    while True:
        answer = ask("Largest model to keep, in parameters "
                     "(8b = 8 billion, 500m = million): ")
        text = answer.strip()
        if not text:
            return None
        limit = parse_limit(text)
        if limit is not None:
            return limit
        print("error: '%s' is not a parameter count. Use 8, 8b, 0.5b or 500m."
              % text, file=sys.stderr)


def show(models, limit, sheet):
    """Split the inventory into (over, under, unknown)."""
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
        description="Uninstall installed models whose parameter count is above "
                    "a limit (8 or 8b = 8 billion, 500m = 500 million).")
    parser.add_argument("limit", metavar="LIMIT", nargs="?", default=None,
                        help="largest parameter count to keep, e.g. 8, 8b, 0.5b, "
                             "500m. Leave it out and it is asked for.")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--yes", action="store_true",
                        help="Remove without asking (the list is still printed).")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show what would be removed, delete nothing.")
    parser.add_argument("--sizes", default=str(SHEET),
                        help="spreadsheet used when a model reports no parameter "
                             "size (default: %(default)s).")
    args = parser.parse_args(argv)

    if args.limit is None:
        limit = ask_limit()
        if limit is None:
            print("No limit given; nothing was removed.")
            return 2
    else:
        limit = parse_limit(args.limit)
        if limit is None:
            print("error: '%s' is not a parameter count. Use a number such as 8, "
                  "8b or 500m." % args.limit, file=sys.stderr)
            return 2
    shown_limit = format_params(limit)

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
        models = inventory(api)
    except TrimError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    sheet = read_sheet_sizes(Path(args.sizes) if Path(args.sizes).is_absolute()
                             else SCRIPT_DIR / args.sizes)
    over, under, unknown = show(models, limit, sheet)

    print("Limit            : %s (%s parameters)" % (shown_limit,
                                                     "{:,.0f}".format(limit)))
    print("Installed models : %d" % len(models))
    print("Over the limit   : %d (%s)"
          % (len(over), format_gb(sum(item[0]["bytes"] for item in over))))
    for model, size, source in over[:LIST_CAP]:
        note = "" if source == "model" else "  (size from the spreadsheet)"
        print("  %-40s %8s  %8s%s"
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
        except TrimError as exc:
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
    except TrimError as exc:
        print("warning: could not re-read the inventory to confirm the removals "
              "(%s); treat them as unverified" % exc, file=sys.stderr)
        removed = attempted
    else:
        for model in attempted:
            if model["name"].lower() in surviving:
                failures.append((model["name"],
                                 "still installed after delete"))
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
