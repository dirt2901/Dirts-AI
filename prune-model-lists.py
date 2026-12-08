#!/usr/bin/env python3
"""Remove models that do not load from the large/small/tiny model lists.

Every name in models-large.txt, models-small.txt and models-tiny.txt is
checked against the local Ollama server: it must be installed, and it must
load (an empty request that then appears in /api/ps). A model that fails is
removed from all three lists, with the reason printed.

Models that install but cannot generate (embedding-style models) are not
counted as failures: they are left in place. A model that is not installed at
all has not loaded, so it is removed.

Usage:
    python3 prune-model-lists.py
    python3 prune-model-lists.py --dry-run

Launchers for each platform:
    prune-model-lists.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import sys
import time
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent


class PruneError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise PruneError("Invalid --api value '%s'. Expected a full URL such as "
                         "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise PruneError("Invalid --api scheme '%s'. Only http and https are "
                         "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise PruneError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise PruneError("Refusing a non-loopback endpoint '%s'. Pass "
                         "--allow-remote to override deliberately." % text)
    shown = "[%s]" % host if ":" in host else host
    netloc = shown if uri.port is None else "%s:%d" % (shown, uri.port)
    return "%s://%s" % (uri.scheme.lower(), netloc)


def http_json(url, *, method="GET", body=None, timeout=120):
    data = None
    headers = {"Accept": "application/json"}
    if body is not None:
        data = json.dumps(body).encode("utf-8")
        headers["Content-Type"] = "application/json"
    req = request.Request(url, data=data, headers=headers, method=method)
    try:
        with OPENER.open(req, timeout=timeout) as response:
            return json.loads(response.read().decode("utf-8"))
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise PruneError(("HTTP %s %s" % (exc.code, exc.reason))
                         + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise PruneError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise PruneError("the response from %s was not JSON" % url) from None


def installed_models(api):
    payload = http_json(api + "/api/tags", timeout=20)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise PruneError("the inventory answer is malformed")
    names = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise PruneError("the inventory answer has a malformed entry")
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


def residency(api):
    payload = http_json(api + "/api/ps", timeout=10)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise PruneError("the residency answer is malformed")
    return payload["models"]


def is_loaded(name, loaded):
    base = name.lower()
    if base.endswith(":latest"):
        base = base[:-len(":latest")]
    for entry in loaded:
        entry_name = str(entry.get("name", "")).lower()
        if entry_name.endswith(":latest"):
            entry_name = entry_name[:-len(":latest")]
        if entry_name == base:
            return True
    return False


def probe(api, name, installed):
    """None if the model loads (or simply cannot generate), else a reason."""
    resolved = resolve_installed(name, installed)
    if not resolved:
        return "not installed"
    try:
        http_json(api + "/api/generate", method="POST", timeout=600,
                  body={"model": resolved, "prompt": "", "keep_alive": 60})
    except PruneError as exc:
        text = str(exc).lower()
        # An MLX-only model cannot run without the MLX runtime. macOS is where
        # MLX models belong, so keep them there; everywhere else they have not
        # loaded and are removed like any other failure.
        if "requires mlx" in text or "mlx runtime" in text:
            return None if sys.platform == "darwin" else str(exc)
        if "does not support" in text:
            return None
        return str(exc)
    try:
        loaded = is_loaded(resolved, residency(api))
    except PruneError as exc:
        return "could not read /api/ps: %s" % exc
    if not loaded:
        return "did not appear in /api/ps after loading"
    try:
        http_json(api + "/api/generate", method="POST", timeout=120,
                  body={"model": resolved, "keep_alive": 0})
        deadline = time.monotonic() + 20
        while time.monotonic() < deadline:
            if not is_loaded(resolved, residency(api)):
                break
            time.sleep(0.4)
    except PruneError:
        pass  # the model loaded; a failed unload is a warning, not a list reason
    return None


def read_lines(path):
    return path.read_text(encoding="utf-8").splitlines(keepends=True) if path.is_file() else []


def line_name(line):
    return line.split("#", 1)[0].strip() if line else ""


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Remove models that do not load from the large/small/tiny lists.")
    parser.add_argument("--large", default="models-large.txt", help="every model")
    parser.add_argument("--small", default="models-small.txt", help="models < 14B")
    parser.add_argument("--tiny", default="models-tiny.txt", help="models < 9B")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Check and report, but do not rewrite the lists.")
    args = parser.parse_args(argv)

    paths = [SCRIPT_DIR / args.large, SCRIPT_DIR / args.small, SCRIPT_DIR / args.tiny]
    contents = {}
    order = []
    seen = set()
    for path in paths:
        contents[path] = read_lines(path)
        for line in contents[path]:
            name = line_name(line)
            if name and name.lower() not in seen:
                seen.add(name.lower())
                order.append(name)
    if not order:
        print("Nothing to check: the model lists are empty.")
        return 0

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
        installed = installed_models(api)
    except PruneError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    removed = {}
    checked = 0
    for name in order:
        checked += 1
        reason = probe(api, name, installed)
        print("  %-40s %s" % (name, "ok" if reason is None else "REMOVE: " + reason),
              flush=True)
        if reason is not None:
            removed[name.lower()] = reason

    changed = []
    for path in paths:
        kept = []
        dropped = 0
        for line in contents[path]:
            if line_name(line).lower() in removed:
                dropped += 1
                continue
            kept.append(line)
        if dropped:
            changed.append((path, dropped, len(contents[path]) - dropped))
            if not args.dry_run:
                path.write_text("".join(kept), encoding="utf-8", newline="")

    print("")
    print("Checked          : %d models" % checked)
    print("Removed          : %d models" % len(removed))
    for path in paths:
        hit = next((c for c in changed if c[0] == path), None)
        if hit:
            print("  %-18s -%d lines, %d left%s"
                  % (path.name, hit[1], hit[2], " (dry run)" if args.dry_run else ""))
        else:
            print("  %-18s unchanged" % path.name)
    if removed:
        print("Models removed from all lists:")
        for name, reason in sorted(removed.items()):
            print("  %s: %s" % (name, reason))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        sys.exit(130)
