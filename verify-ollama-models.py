#!/usr/bin/env python3
"""Verify that every installed Ollama model loads, and list the ones that do not.

For each model in the installed inventory (/api/tags) this script:
  1. loads it with an empty /api/generate request,
  2. confirms it appears in /api/ps,
  3. unloads it again, so testing hundreds of models does not fill memory.

A model that fails is retried --retries more times (waiting --retry-delay
seconds between attempts), because a busy system can make a healthy model
look broken. Only models that still fail after the last attempt are written,
one per line, to models-that-dont-load.txt (--out); the reasons are printed
as they happen and repeated in the summary. An empty file means every model
loaded. A model that installs but cannot generate ("does not support
generate", e.g. an embedding model) is not counted as a load failure, matching
prune-model-lists.py: it loads for its own endpoint, just not this one.

--remove-400 finishes the job for models whose test came back as HTTP 400
(that includes "does not support generate"): this is what a plain run does,
so they are listed and uninstalled, each removal verified against /api/tags.
Every 400 model is also appended to ollama-400-errors.txt (--errors-out)
before that, including runs with --keep-400, so ollama-clean-models.py can
keep them out of the clean spreadsheet even after they are uninstalled.
--keep-400 turns the removal off and only reports them; --dry-run lists them
and writes nothing.

Usage:
    python3 verify-ollama-models.py
    python3 verify-ollama-models.py --retries 2 --retry-delay 10
    python3 verify-ollama-models.py --retries 0 --out failed.txt
    python3 verify-ollama-models.py --dry-run
    python3 verify-ollama-models.py --keep-400

Launchers for each platform:
    verify-ollama-models.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import sys
import time
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent


class VerifyError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise VerifyError("Invalid --api value '%s'. Expected a full URL such as "
                          "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise VerifyError("Invalid --api scheme '%s'. Only http and https are "
                          "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise VerifyError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise VerifyError("Refusing a non-loopback endpoint '%s'. Pass "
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
            raw = response.read()
            if not raw.strip():
                raise VerifyError("the response from %s was empty" % url)
            return json.loads(raw.decode("utf-8"))
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise VerifyError(("HTTP %s %s" % (exc.code, exc.reason))
                          + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise VerifyError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise VerifyError("the response from %s was not JSON" % url) from None


def installed_models(api):
    """Every installed model name from /api/tags, shape-checked."""
    payload = http_json(api + "/api/tags", timeout=20)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise VerifyError("the inventory answer is malformed")
    names = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise VerifyError("the inventory answer has a malformed entry")
        if entry["name"].strip():
            names.append(entry["name"])
    return names


def base_name(name):
    base = str(name).strip().lower()
    return base[:-len(":latest")] if base.endswith(":latest") else base


def residency(api):
    payload = http_json(api + "/api/ps", timeout=10)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise VerifyError("the residency answer is malformed")
    return payload["models"]


def is_loaded(name, loaded):
    base = base_name(name)
    return any(base_name(str(entry.get("name", ""))) == base
               for entry in loaded if isinstance(entry, dict))


def unload_quietly(api, model):
    """Best-effort unload: a failure here never fails the load test itself."""
    try:
        http_json(api + "/api/generate", method="POST", timeout=120,
                  body={"model": model, "keep_alive": 0})
    except VerifyError:
        return
    deadline = time.monotonic() + 20
    while time.monotonic() < deadline:
        try:
            if not is_loaded(model, residency(api)):
                return
        except VerifyError:
            return
        time.sleep(0.4)


def verify_once(api, model):
    """One load attempt: ('loaded'|'unsupported'|'failed', reason)."""
    try:
        http_json(api + "/api/generate", method="POST", timeout=600,
                  body={"model": model, "prompt": "", "keep_alive": 60})
    except VerifyError as exc:
        text = str(exc).lower()
        if "does not support" in text:
            return "unsupported", str(exc)
        if sys.platform == "darwin" and ("requires mlx" in text or "mlx runtime" in text):
            # MLX models belong on macOS; prune-model-lists keeps them there.
            return "unsupported", str(exc)
        return "failed", str(exc)
    try:
        loaded = is_loaded(model, residency(api))
    except VerifyError as exc:
        unload_quietly(api, model)
        return "failed", "could not read /api/ps: %s" % exc
    if not loaded:
        unload_quietly(api, model)
        return "failed", "did not appear in /api/ps after loading"
    unload_quietly(api, model)
    return "loaded", ""


def verify_model(api, model, retries, retry_delay):
    """Load-test one model, repeating the test on failure (busy systems lie)."""
    status, reason = verify_once(api, model)
    attempt = 0
    while status == "failed" and attempt < retries:
        attempt += 1
        print("    retry %d/%d in %ss (%s)"
              % (attempt, retries, retry_delay, reason), flush=True)
        if retry_delay > 0:
            time.sleep(retry_delay)
        status, reason = verify_once(api, model)
    return status, reason, attempt


def is_http_400(reason):
    """True when a test failure came back as HTTP 400 from Ollama."""
    return "http 400" in str(reason or "").lower()


def read_400_record(path):
    """Names already recorded as HTTP 400 failures."""
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        return set()
    except OSError as exc:
        print("warning: could not read %s (%s)" % (path, exc), file=sys.stderr)
        return set()
    return {base_name(line.split("#", 1)[0].strip())
            for line in text.splitlines()
            if line.split("#", 1)[0].strip()}


def record_400(path, names, already):
    """Merge HTTP 400 names into the record file; returns how many were new.

    The file is an append-only history of models Ollama answered 400 for, so
    ollama-clean-models.py can keep them out of the clean spreadsheet even
    after they have been uninstalled.
    """
    new = []
    for name in names:
        key = base_name(name)
        if key and key not in already:
            already.add(key)
            new.append(name.strip())
    if not new:
        return 0
    existing = []
    try:
        existing = [line.split("#", 1)[0].strip()
                    for line in path.read_text(encoding="utf-8").splitlines()
                    if line.split("#", 1)[0].strip()]
    except (FileNotFoundError, OSError):
        existing = []
    merged = []
    seen = set()
    for name in existing + new:
        key = base_name(name)
        if key and key not in seen:
            seen.add(key)
            merged.append(name)
    merged.sort(key=str.lower)
    try:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text("".join(name + "\n" for name in merged),
                        encoding="utf-8", newline="\n")
    except OSError as exc:
        print("warning: could not write %s (%s)" % (path, exc), file=sys.stderr)
        return 0
    return len(new)


def delete_model(api, model):
    """Remove one model; None on success, the reason on failure."""
    req = request.Request(api + "/api/delete",
                          data=json.dumps({"model": model}).encode("utf-8"),
                          headers={"Content-Type": "application/json",
                                   "Accept": "application/json"},
                          method="DELETE")
    try:
        with OPENER.open(req, timeout=120) as response:
            response.read()
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        if exc.code != 404:
            return ("HTTP %s %s" % (exc.code, exc.reason)) + (": " + detail if detail else "")
        # 404 means it is already gone; the inventory check below decides.
    except (error.URLError, TimeoutError, OSError) as exc:
        return str(getattr(exc, "reason", exc))
    return None


def remove_models(api, names):
    """Delete the given models, verifying each against /api/tags.

    Returns (removed, failures); a failed delete is reported and the rest
    carry on, so one stubborn model cannot stop the cleanup.
    """
    removed = []
    failures = []
    attempted = []
    print("")
    print("Removing %d model(s) that returned HTTP 400..." % len(names))
    for model in names:
        problem = delete_model(api, model)
        if problem is not None:
            failures.append((model, problem))
            print("  %-44s FAILED: %s" % (model, problem), flush=True)
            continue
        attempted.append(model)
        print("  %-44s deleted" % model, flush=True)
    try:
        surviving = {base_name(name) for name in installed_models(api)}
    except VerifyError as exc:
        print("warning: could not re-read the inventory to confirm the removals "
              "(%s); treat them as unverified" % exc, file=sys.stderr)
        removed = attempted
    else:
        for model in attempted:
            if base_name(model) in surviving:
                failures.append((model, "still installed after delete"))
            else:
                removed.append(model)
    return removed, failures


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Verify every installed Ollama model loads, saving the "
                    "ones that do not to a text file.")
    parser.add_argument("--out", default="models-that-dont-load.txt",
                        help="where failed model names are written, one per "
                             "line; relative paths resolve next to this script "
                             "(default: %(default)s).")
    parser.add_argument("--retries", type=int, default=1,
                        help="repeat a failed load test this many extra times "
                             "(default: %(default)s).")
    parser.add_argument("--retry-delay", type=float, default=5,
                        help="seconds to wait between attempts on one model "
                             "(default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--errors-out", default="ollama-400-errors.txt",
                        help="record of every model that returned HTTP 400, "
                             "appended to and never emptied; "
                             "ollama-clean-models.py filters with it "
                             "(default: %(default)s).")
    parser.add_argument("--keep-400", dest="remove_400", action="store_false",
                        help="Keep models whose load test returned HTTP 400 "
                             "instead of uninstalling them (default: uninstall "
                             "them).")
    parser.add_argument("--yes", action="store_true",
                        help="Accepted for compatibility; 400 removals need no "
                             "confirmation.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Run the tests but do not write the failures file "
                             "and remove nothing.")
    args = parser.parse_args(argv)

    if args.retries < 0:
        print("error: --retries cannot be negative", file=sys.stderr)
        return 2
    if args.retry_delay < 0:
        print("error: --retry-delay cannot be negative", file=sys.stderr)
        return 2

    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
        models = installed_models(api)
    except VerifyError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    models = sorted(set(models), key=str.lower)
    print("Installed models : %d" % len(models))
    print("Retries per model: %d (delay %ss)" % (args.retries, args.retry_delay))
    print("")

    loaded = 0
    unsupported = []
    failures = []
    bad_400 = []
    for position, model in enumerate(models, start=1):
        label = "[%d/%d] %s" % (position, len(models), model)
        print(label, flush=True)
        status, reason, attempts = verify_model(api, model, args.retries,
                                                args.retry_delay)
        if status == "loaded":
            loaded += 1
            note = "ok" + (" after %d retry(ies)" % attempts if attempts else "")
            print("    %s" % note, flush=True)
        elif status == "unsupported":
            unsupported.append((model, reason))
            print("    installed, but cannot generate (%s)" % reason, flush=True)
        else:
            failures.append((model, reason))
            print("    FAILED after %d attempt(s): %s"
                  % (attempts + 1, reason), file=sys.stderr, flush=True)
        if is_http_400(reason):
            bad_400.append((model, reason))

    if not args.dry_run:
        try:
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_text("".join(model + "\n" for model, _ in failures),
                           encoding="utf-8", newline="\n")
        except OSError as exc:
            print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
            return 1

    errors_out = Path(args.errors_out)
    if not errors_out.is_absolute():
        errors_out = SCRIPT_DIR / errors_out
    if bad_400 and not args.dry_run:
        known = read_400_record(errors_out)
        added = record_400(errors_out, [model for model, _ in bad_400], known)
        print("HTTP 400 record  : +%d name(s) (%d total in %s)"
              % (added, len(known), errors_out))

    print("")
    print("Tested           : %d model(s)" % len(models))
    print("Loaded           : %d" % loaded)
    print("Cannot generate  : %d (not counted as load failures)" % len(unsupported))
    print("Failed to load   : %d" % len(failures))
    if bad_400:
        print("Returned HTTP 400: %d" % len(bad_400))
    if failures:
        print("Models that don't load:")
        for model, reason in failures:
            print("  %s: %s" % (model, reason))
    if args.dry_run:
        print("(dry run - nothing written)")
    else:
        print("Failures written : %s (%d name(s))" % (out, len(failures)))

    if not args.remove_400:
        if bad_400:
            print("")
            print("Kept %d model(s) that returned HTTP 400 (--keep-400)."
                  % len(bad_400))
        return 0

    if not bad_400:
        print("")
        print("Nothing to remove: no model returned HTTP 400.")
        return 0

    print("")
    print("Models that returned HTTP 400 (uninstalling):")
    for model, reason in bad_400:
        print("  %-44s %s" % (model, reason))
    if args.dry_run:
        print("(dry run - nothing removed)")
        return 0

    removed, delete_failures = remove_models(api, [model for model, _ in bad_400])
    print("")
    print("Removed           : %d model(s) that returned HTTP 400" % len(removed))
    if delete_failures:
        print("Delete failures   : %d (noted above; the rest were removed)"
              % len(delete_failures), file=sys.stderr)
        for model, reason in delete_failures:
            print("  %s: %s" % (model, reason), file=sys.stderr)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Models already tested stay tested; the failures "
              "file was not written.", file=sys.stderr)
        sys.exit(130)
