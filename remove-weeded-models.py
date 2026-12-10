#!/usr/bin/env python3
"""Uninstall the models recorded in weeded-models.txt.

load-ollama-new-models.py writes every model it weeds out for having no chat
support into weeded-models.txt, and keeps the names from earlier runs. This
script finishes the job for the ones an older run already pulled and installed:
it removes them so they cannot sit in the inventory (or reach the model lists)
after the weeding rule exists.

Deleting is guarded, never decided by the file alone. Each name is matched
against the installed inventory, and before anything is removed Ollama itself
is asked what the model can do: a model that reports "completion" is kept and
reported, a model whose capabilities cannot be read is kept as unconfirmed, and
only a model that clearly cannot chat (embedding or decision) is removed. A
stale or hand-edited file therefore cannot delete a chat model.

The list and its total size are printed before anything happens; --yes skips
the question and --dry-run deletes nothing. Each delete is checked against
/api/tags. A delete that fails is reported and the run continues; only problems
that stop the whole run (Ollama not answering, the file unreadable) exit 1.

Usage:
    python3 remove-weeded-models.py
    python3 remove-weeded-models.py --dry-run
    python3 remove-weeded-models.py --yes
    python3 remove-weeded-models.py --file other-weeded.txt --api http://127.0.0.1:11434

Launchers for each platform:
    remove-weeded-models.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import sys
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
LIST_CAP = 50


class WeededError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise WeededError("Invalid --api value '%s'. Expected a full URL such as "
                          "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise WeededError("Invalid --api scheme '%s'. Only http and https are "
                          "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise WeededError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise WeededError("Refusing a non-loopback endpoint '%s'. Pass "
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
                raise WeededError("the response from %s was empty" % url)
            return json.loads(raw.decode("utf-8"))
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise WeededError(("HTTP %s %s" % (exc.code, exc.reason))
                          + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise WeededError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise WeededError("the response from %s was not JSON" % url) from None


def inventory(api):
    """[{name, bytes}] from /api/tags, shape-checked."""
    payload = http_json(api + "/api/tags")
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise WeededError("the inventory answer is malformed")
    models = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise WeededError("the inventory answer has a malformed entry")
        size = entry.get("size")
        models.append({
            "name": entry["name"],
            "bytes": int(size) if isinstance(size, (int, float)) else 0,
        })
    return models


def base_name(name):
    base = name.strip().lower()
    return base[:-len(":latest")] if base.endswith(":latest") else base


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


def show_capabilities(api, model):
    """What Ollama says the installed model can do, or None when it will not say."""
    try:
        payload = http_json(api + "/api/show", method="POST", timeout=30,
                            body={"model": model})
    except WeededError:
        return None
    if not isinstance(payload, dict):
        return None
    capabilities = payload.get("capabilities")
    if not isinstance(capabilities, list) or not capabilities:
        # An empty or missing list is "not worked out", not "cannot chat".
        return None
    return [str(c).lower() for c in capabilities]


def read_names(path):
    """Names from the file, one per line, '#' starts a comment."""
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        return None
    except OSError as exc:
        raise WeededError("cannot read %s: %s" % (path, exc)) from None
    names = []
    seen = set()
    for line in text.splitlines():
        name = line.split("#", 1)[0].strip()
        if not name or base_name(name) in seen:
            continue
        seen.add(base_name(name))
        names.append(name)
    return names


def format_gb(count):
    return "%.1f GB" % (count / 1e9)


def ask(question):
    try:
        return input(question)
    except EOFError:
        return ""


def classify(api, wanted, installed):
    """Split the file's names into (removable, kept, missing).

    removable: installed and Ollama confirms it cannot chat.
    kept: installed but chat-capable or unconfirmed - never removed.
    missing: not installed under that name.
    """
    removable = []
    kept = []
    missing = []
    for name in wanted:
        resolved = resolve_installed(name, installed)
        if not resolved:
            missing.append(name)
            continue
        capabilities = show_capabilities(api, resolved)
        if capabilities is None:
            kept.append((resolved, "capabilities could not be read"))
            continue
        if "completion" in capabilities:
            kept.append((resolved, "Ollama says it supports chat (%s)"
                         % ", ".join(capabilities)))
            continue
        removable.append(resolved)
    return removable, kept, missing


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Uninstall the models recorded in weeded-models.txt, after "
                    "Ollama confirms each one cannot chat.")
    parser.add_argument("--file", dest="source", default="weeded-models.txt",
                        help="names to remove; relative paths resolve next to "
                             "this script (default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--yes", action="store_true",
                        help="Remove without asking (the list is still printed).")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show what would be removed, delete nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    try:
        wanted = read_names(source)
    except WeededError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1
    if wanted is None:
        print("No %s yet: nothing has been weeded, so nothing is removed."
              % source.name)
        return 0
    if not wanted:
        print("%s has no model names: nothing is removed." % source.name)
        return 0

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
        installed = inventory(api)
    except WeededError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    sizes = {entry["name"].lower(): entry["bytes"] for entry in installed}
    removable, kept, missing = classify(api, wanted, [entry["name"] for entry in installed])
    removable.sort(key=str.lower)
    total = sum(sizes.get(name.lower(), 0) for name in removable)

    print("Weeded list      : %s (%d name(s))" % (source, len(wanted)))
    print("Installed now    : %d model(s)" % len(installed))
    print("To remove        : %d (%s) - Ollama confirms no chat support"
          % (len(removable), format_gb(total)))
    for name in removable[:LIST_CAP]:
        print("  %-40s %8s" % (name, format_gb(sizes.get(name.lower(), 0))))
    if len(removable) > LIST_CAP:
        print("  ... and %d more" % (len(removable) - LIST_CAP))
    if kept:
        print("Kept             : %d (never removed on a guess)" % len(kept))
        for name, reason in kept[:10]:
            print("  %-40s %s" % (name, reason))
        if len(kept) > 10:
            print("  ... and %d more" % (len(kept) - 10))
    if missing:
        print("Not installed    : %d%s"
              % (len(missing),
                 " (" + ", ".join(missing[:10])
                 + (" ..." if len(missing) > 10 else "") + ")"))

    if not removable:
        print("Nothing to remove: no weeded model is installed and confirmed "
              "unable to chat.")
        return 0
    if args.dry_run:
        print("(dry run - nothing removed)")
        return 0
    if not args.yes:
        answer = ask("Remove %d weeded model(s)? [y/N] " % len(removable))
        if answer.strip().lower() not in ("y", "yes"):
            print("Nothing removed.")
            return 0

    print("")
    print("Removing %d weeded model(s)..." % len(removable))
    attempted = []
    failures = []
    for name in removable:
        try:
            http_json(api + "/api/delete", method="DELETE",
                      body={"model": name}, allow_empty=True)
        except WeededError as exc:
            # A model that is already gone is not a failure; the check below
            # against /api/tags decides.
            if "HTTP 404" in str(exc):
                attempted.append(name)
                print("  %-40s already gone" % name, flush=True)
                continue
            failures.append((name, str(exc)))
            print("  %-40s FAILED: %s" % (name, exc), flush=True)
        else:
            attempted.append(name)
            print("  %-40s deleted" % name, flush=True)

    removed = []
    try:
        surviving = {entry["name"].lower() for entry in inventory(api)}
    except WeededError as exc:
        print("warning: could not re-read the inventory to confirm the removals "
              "(%s); treat them as unverified" % exc, file=sys.stderr)
        removed = attempted
    else:
        for name in attempted:
            if name.lower() in surviving:
                failures.append((name, "still installed after delete"))
            else:
                removed.append(name)

    print("")
    print("Removed          : %d model(s), %s freed"
          % (len(removed), format_gb(sum(sizes.get(name.lower(), 0)
                                        for name in removed))))
    if kept:
        print("Kept             : %d" % len(kept))
    if failures:
        print("Failed           : %d (noted above; the run continues)"
              % len(failures), file=sys.stderr)
        for name, reason in failures:
            print("  %s: %s" % (name, reason), file=sys.stderr)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Models already deleted stay deleted.",
              file=sys.stderr)
        sys.exit(130)
