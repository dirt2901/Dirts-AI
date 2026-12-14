#!/usr/bin/env python3
"""Copy the clean catalog without the models Ollama already has.

Reads catalogs/ollama-clean-models.csv (written by ollama-clean-models.py) and
writes catalogs/ollama-dont-have.csv containing only the entries Ollama does
not already have. "Already has" means the installed inventory (/api/tags)
plus anything currently resident (/api/ps); a resident model the inventory
read missed is still removed. Names compare case-insensitively with ":latest"
ignored, so "x", "x:latest" and "X" are the same model.

The header, column order, row order and cell values of kept rows are preserved
exactly; this is the clean spreadsheet minus the models already in Ollama.

Usage:
    python3 ollama-dont-have.py
    python3 ollama-dont-have.py --dry-run
    python3 ollama-dont-have.py --in catalogs/ollama-clean-models.csv --out catalogs/ollama-dont-have.csv
    python3 ollama-dont-have.py --api http://127.0.0.1:11434

Launchers for each platform:
    ollama-dont-have.bat / .sh / .mac
"""
import argparse
import csv
import ipaddress
import json
import sys
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent


class DontHaveError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise DontHaveError("Invalid --api value '%s'. Expected a full URL such as "
                            "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise DontHaveError("Invalid --api scheme '%s'. Only http and https are "
                            "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise DontHaveError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise DontHaveError("Refusing a non-loopback endpoint '%s'. Pass "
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
        raise DontHaveError("HTTP %s %s from %s" % (exc.code, exc.reason, url)) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise DontHaveError("cannot reach %s: %s" % (url, exc)) from None
    except ValueError:
        raise DontHaveError("the answer from %s was not JSON" % url) from None


def model_names(payload, what):
    """Names from a /api/tags or /api/ps answer; a bad shape is an error."""
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise DontHaveError("the %s answer is malformed" % what)
    names = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise DontHaveError("the %s answer has a malformed entry" % what)
        name = entry["name"].strip()
        if name:
            names.append(name)
    return names


def normalized(name):
    """Lowercase comparison key: spreadsheet protection off, ':latest' ignored."""
    text = str(name or "").strip()
    if text.startswith("'"):
        text = text[1:]
    text = text.lower()
    return text[:-len(":latest")] if text.endswith(":latest") else text


def read_rows(path):
    """(fieldnames, rows) from the spreadsheet; the model column is required."""
    try:
        handle = path.open(newline="", encoding="utf-8")
    except FileNotFoundError:
        raise DontHaveError(
            "%s not found. Run ollama-clean-models.py first to build it." % path) from None
    except OSError as exc:
        raise DontHaveError("cannot read %s: %s" % (path, exc)) from None
    with handle:
        reader = csv.DictReader(handle)
        fieldnames = reader.fieldnames or []
        if "model" not in fieldnames:
            raise DontHaveError("%s has no model column; refusing to filter it" % path)
        rows = []
        for line_no, row in enumerate(reader, start=2):
            if None in row:
                raise DontHaveError("%s line %d has more fields than the header"
                                     % (path, line_no))
            rows.append({name: ("" if row.get(name) is None else row.get(name))
                         for name in fieldnames})
    return fieldnames, rows


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Copy catalogs/ollama-clean-models.csv to "
                    "catalogs/ollama-dont-have.csv without the models Ollama "
                    "already has.")
    parser.add_argument("--in", dest="source",
                        default=str(Path("catalogs") / "ollama-clean-models.csv"),
                        help="spreadsheet to filter; relative paths resolve "
                             "next to this script (default: %(default)s).")
    parser.add_argument("--out", default=str(Path("catalogs") / "ollama-dont-have.csv"),
                        help="don't-have copy to write; relative paths resolve "
                             "next to this script (default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Report what would be removed, write nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    if source.resolve() == out.resolve():
        print("error: --in and --out are the same file (%s); refusing to "
              "overwrite the input" % source, file=sys.stderr)
        return 2

    try:
        fieldnames, rows = read_rows(source)
    except DontHaveError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        installed = model_names(http_json(api + "/api/tags"), "inventory")
    except DontHaveError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    loaded = []
    try:
        loaded = model_names(http_json(api + "/api/ps", timeout=10), "residency")
    except DontHaveError as exc:
        print("note: could not read what is loaded (%s); using the installed "
              "inventory only" % exc, file=sys.stderr)

    installed_keys = {normalized(name) for name in installed}
    have_keys = installed_keys | {normalized(name) for name in loaded}
    resident_only = len(have_keys - installed_keys)

    kept = []
    removed = 0
    for row in rows:
        if normalized(row.get("model")) in have_keys:
            removed += 1
            continue
        kept.append(row)

    if not args.dry_run:
        try:
            out.parent.mkdir(parents=True, exist_ok=True)
            with out.open("w", newline="", encoding="utf-8") as handle:
                writer = csv.DictWriter(handle, fieldnames=fieldnames,
                                        lineterminator="\r\n")
                writer.writeheader()
                writer.writerows(kept)
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    print("Input             : %s (%d row(s))" % (source, len(rows)))
    print("Already in Ollama : %d installed, %d resident-only"
          % (len(installed_keys), resident_only))
    print("Removed (have)    : %d" % removed)
    print("Don't have        : %d row(s)%s"
          % (len(kept), " (dry run - nothing written)" if args.dry_run else ""))
    if not args.dry_run:
        print("Written to        : %s" % out)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
