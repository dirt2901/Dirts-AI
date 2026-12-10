#!/usr/bin/env python3
"""Write ignore-models.txt: what get-updates must not consider again.

Two groups go into the file:
  1. every model Ollama already has - the installed inventory (/api/tags) plus
     anything currently loaded (/api/ps), so a model the inventory read missed
     is still covered;
  2. every model on weeded-models.txt - the ones that cannot chat, which must
     never be picked again even though they are no longer installed.

Names are merged without duplicates (":latest" is ignored when comparing, and
the installed spelling wins), sorted, and written with a short header. The file
is only rewritten when its content would change, so a second run is a no-op.

update-ollama-models.py reads this file and drops these models both from the
catalog scrape and from the rows already accumulated in the missing-models
spreadsheet, which is why an installed model stops being reported as missing.

Usage:
    python3 build-ignore-list.py
    python3 build-ignore-list.py --dry-run
    python3 build-ignore-list.py --out ignore-models.txt --weeded weeded-models.txt

Launchers for each platform:
    build-ignore-list.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import sys
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent


class IgnoreError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise IgnoreError("Invalid --api value '%s'. Expected a full URL such as "
                          "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise IgnoreError("Invalid --api scheme '%s'. Only http and https are "
                          "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise IgnoreError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise IgnoreError("Refusing a non-loopback endpoint '%s'. Pass "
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
        raise IgnoreError("HTTP %s %s from %s" % (exc.code, exc.reason, url)) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise IgnoreError("cannot reach %s: %s" % (url, exc)) from None
    except ValueError:
        raise IgnoreError("the answer from %s was not JSON" % url) from None


def model_names(payload, what):
    """Names from a /api/tags or /api/ps answer; a bad shape is an error."""
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise IgnoreError("the %s answer is malformed" % what)
    names = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise IgnoreError("the %s answer has a malformed entry" % what)
        name = entry["name"].strip()
        if name:
            names.append(name)
    return names


def normalized(name):
    name = name.strip().lower()
    return name[:-len(":latest")] if name.endswith(":latest") else name


def read_names(path):
    """Names from a list file, '#' starts a comment; None when it is absent."""
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        return None
    except OSError as exc:
        raise IgnoreError("cannot read %s: %s" % (path, exc)) from None
    names = []
    for line in text.splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            names.append(name)
    return names


def merge(preferred, extra):
    """Unique names by normalized key; the preferred spelling wins."""
    chosen = {}
    for name in preferred:
        chosen.setdefault(normalized(name), name.strip())
    for name in extra:
        chosen.setdefault(normalized(name), name.strip())
    return sorted(chosen.values(), key=str.lower)


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Write ignore-models.txt from the models Ollama already has "
                    "plus the weeded models, for update-ollama-models.py to skip.")
    parser.add_argument("--out", default="ignore-models.txt",
                        help="file to write; relative paths resolve next to this "
                             "script (default: %(default)s).")
    parser.add_argument("--weeded", default="weeded-models.txt",
                        help="models that cannot chat, added to the ignore list "
                             "(default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show what would be written, write nothing.")
    args = parser.parse_args(argv)

    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    weeded_path = Path(args.weeded)
    if not weeded_path.is_absolute():
        weeded_path = SCRIPT_DIR / weeded_path

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        installed = model_names(http_json(api + "/api/tags"), "inventory")
    except IgnoreError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    loaded = []
    try:
        loaded = model_names(http_json(api + "/api/ps", timeout=10), "residency")
    except IgnoreError as exc:
        print("note: could not read what is loaded (%s); using the inventory"
              % exc, file=sys.stderr)

    try:
        weeded = read_names(weeded_path)
    except IgnoreError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1
    if weeded is None:
        print("note: no %s yet; the ignore list covers installed models only."
              % weeded_path.name)
        weeded = []

    # Installed names first so their spelling wins over a weeded alias.
    names = merge(installed + loaded, weeded)
    extra_loaded = len({normalized(n) for n in loaded} - {normalized(n) for n in installed})

    lines = ["# Models get-updates must not consider: everything Ollama already has,",
             "# plus the weeded models that cannot chat. Rebuilt by build-ignore-list.py.",
             ""]
    text = "\n".join(lines + names) + "\n"
    original = out.read_text(encoding="utf-8") if out.is_file() else ""
    changed = text != original
    if changed and not args.dry_run:
        try:
            out.write_text(text, encoding="utf-8", newline="\n")
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    print("Installed models : %d" % len(installed))
    print("Loaded only      : %d (in /api/ps but not in the inventory)" % extra_loaded)
    print("Weeded models    : %d" % len(weeded))
    print("Ignore list      : %d unique name(s)" % len(names))
    if args.dry_run:
        print("(dry run - nothing written)")
    elif changed:
        print("Written to       : %s" % out)
    else:
        print("Unchanged        : %s" % out)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted.", file=sys.stderr)
        sys.exit(130)
