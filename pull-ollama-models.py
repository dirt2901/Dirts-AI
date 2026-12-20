#!/usr/bin/env python3
"""Pull and load the smallest don't-have models that fit a size budget.

Reads catalogs/ollama-sorted.csv (smallest first, with a running total) and
asks how many gigabytes to spend:

    Download size in GB [1G]:

Blank (or no console) uses the default: 1 GB, or the optional SIZE_GB argument
when one is given. Models are taken in sheet order while the cumulative size
stays within the budget - the same boundary the running_total_gb column
marks. Each selected model is then pulled through Ollama's /api/pull endpoint
(the same operation as `ollama pull`), checked against /api/tags, loaded with
an empty request, and confirmed in /api/ps. Unless --keep-loaded is given it
is unloaded again right after the check, so a long list does not fill memory.
Every model that passes that load check is appended to new-models-loaded.txt
(--loaded-out), one per line as it verifies, so an interrupted run keeps its
progress; failed attempts are recorded there too. Names from earlier runs are
kept and never duplicated. update-model-lists.py then files the verified
models into the tier lists, prunes any listed models that are not installed in
Ollama, and clears the filed names from this file, leaving only the models
that did not load.

A model that cannot be pulled or loaded is printed with the server's own
error, counted under "Failed", and the run carries on with the next model.
Only problems that stop the whole run - Ollama not answering, an unreadable
spreadsheet, a bad size - exit non-zero.

Usage:
    python3 pull-ollama-models.py                 # asks, default 1G
    python3 pull-ollama-models.py 10                # asks, default 10G
    python3 pull-ollama-models.py 500m --yes
    python3 pull-ollama-models.py --dry-run         # show the selection only
    python3 pull-ollama-models.py --keep-loaded

Launchers for each platform:
    pull-ollama-models.bat / .sh / .mac
"""
import argparse
import csv
import ipaddress
import json
import math
import re
import sys
import time
from decimal import Decimal, InvalidOperation
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent


class PullError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())

SIZE_RE = re.compile(r'^(\d+(?:\.\d+)?)\s*(gb|g|mb|m|tb|t)?$', re.IGNORECASE)


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise PullError("Invalid --api value '%s'. Expected a full URL such as "
                        "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise PullError("Invalid --api scheme '%s'. Only http and https are "
                        "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise PullError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise PullError("Refusing a non-loopback endpoint '%s'. Pass "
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
                raise PullError("the response from %s was empty" % url)
            return json.loads(raw.decode("utf-8"))
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise PullError(("HTTP %s %s" % (exc.code, exc.reason))
                        + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise PullError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise PullError("the response from %s was not JSON" % url) from None


def http_stream(url, body, timeout=1800):
    """Yield decoded NDJSON lines from a streaming POST (the pull progress)."""
    req = request.Request(url, data=json.dumps(body).encode("utf-8"),
                          headers={"Content-Type": "application/json",
                                   "Accept": "application/x-ndjson"},
                          method="POST")
    try:
        response = OPENER.open(req, timeout=timeout)
    except error.HTTPError as exc:
        detail = ""
        try:
            parsed = json.loads(exc.read().decode("utf-8", "replace"))
            detail = str(parsed.get("error") or "")
        except Exception:
            pass
        raise PullError(("HTTP %s %s" % (exc.code, exc.reason))
                        + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise PullError(str(getattr(exc, "reason", exc))) from None
    with response:
        for raw in response:
            line = raw.decode("utf-8", "replace").strip()
            if line:
                try:
                    yield json.loads(line)
                except ValueError:
                    continue


def installed_models(api):
    payload = http_json(api + "/api/tags", timeout=20)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise PullError("the inventory answer is malformed")
    names = []
    for entry in payload["models"]:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise PullError("the inventory answer has a malformed entry")
        names.append(entry["name"])
    return names


def base_name(name):
    base = str(name).strip().lower()
    return base[:-len(":latest")] if base.endswith(":latest") else base


def unprotected(text):
    text = str(text or "").strip()
    return text[1:] if text.startswith("'") else text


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


def api_residency(api):
    payload = http_json(api + "/api/ps", timeout=10)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise PullError("the residency answer is malformed")
    return payload["models"]


def is_loaded(name, loaded):
    base = base_name(name)
    return any(base_name(str(entry.get("name", ""))) == base
               for entry in loaded if isinstance(entry, dict))


def wait_gone(api, model, seconds=20):
    deadline = time.monotonic() + seconds
    while True:
        try:
            loaded = api_residency(api)
        except PullError:
            time.sleep(0.6)
            continue
        failures = 0
        if not is_loaded(model, loaded):
            return True
        if time.monotonic() >= deadline:
            return False
        time.sleep(0.4)


def pull(api, model):
    """Stream the pull, showing progress; raise PullError with the server text."""
    completed = {}
    totals = {}
    last_percent = -1
    last_status = ""
    for event in http_stream(api + "/api/pull", {"model": model, "stream": True}):
        if not isinstance(event, dict):
            continue
        if event.get("error"):
            raise PullError(str(event["error"]))
        status = str(event.get("status") or "")
        if status and status != last_status and "pulling" not in status:
            if last_percent >= 0:
                sys.stdout.write("\n")
                last_percent = -1
            print("    %s" % status, flush=True)
            last_status = status
        digest = event.get("digest")
        if digest:
            if "completed" in event:
                completed[digest] = float(event["completed"])
            if "total" in event:
                totals[digest] = float(event["total"])
            total = sum(totals.values())
            if total > 0:
                percent = int(100 * sum(completed.values()) / total)
                if percent != last_percent and (percent >= last_percent + 5 or percent == 100):
                    sys.stdout.write("\r    downloading: %3d%%" % min(percent, 100))
                    sys.stdout.flush()
                    last_percent = percent
    if last_percent >= 0:
        sys.stdout.write("\n")


def unload(api, model):
    try:
        http_json(api + "/api/generate", method="POST", timeout=120,
                  body={"model": model, "keep_alive": 0})
    except PullError as exc:
        print("    warning: could not unload %s (%s)" % (model, exc), file=sys.stderr)
        return
    if not wait_gone(api, model):
        print("    warning: %s did not unload within 20s" % model, file=sys.stderr)


def unload_leftovers(api, names):
    """Unload anything from this run still resident (best effort)."""
    wanted = {base_name(name) for name in names}
    try:
        resident = api_residency(api)
    except PullError as exc:
        print("    note: could not check which models are still loaded (%s)" % exc,
              file=sys.stderr)
        return
    for entry in resident:
        name = str(entry.get("name") or "")
        if name and base_name(name) in wanted:
            unload(api, name)


def parse_size_gb(text):
    """'1', '1G', '1GB', '500M', '1.5TB' -> Decimal gigabytes; None if invalid."""
    match = SIZE_RE.match(str(text or "").strip())
    if not match:
        return None
    try:
        value = Decimal(match.group(1))
    except InvalidOperation:
        return None
    if value <= 0 or not math.isfinite(float(value)):
        return None
    unit = (match.group(2) or "gb").lower()
    if unit in ("m", "mb"):
        value /= Decimal(1000)
    elif unit in ("t", "tb"):
        value *= Decimal(1000)
    return value


def format_decimal(value):
    return format(value.normalize(), "f")


def ask(question):
    try:
        return input(question)
    except EOFError:
        return ""


def ask_size(default_text):
    """Ask for the budget until one parses; Enter/EOF keeps the default."""
    while True:
        answer = ask("Download size in GB [%sG]: " % default_text)
        text = answer.strip() or default_text
        size = parse_size_gb(text)
        if size is not None:
            return size
        print("error: '%s' is not a size. Use a number of gigabytes such as 1, "
              "1.5, 500m or 2tb." % text, file=sys.stderr)


def read_rows(path):
    """(fieldnames, rows) from the sorted spreadsheet; model/size required."""
    try:
        handle = path.open(newline="", encoding="utf-8")
    except FileNotFoundError:
        raise PullError(
            "%s not found. Run ollama-sorted.py first to build it." % path) from None
    except OSError as exc:
        raise PullError("cannot read %s: %s" % (path, exc)) from None
    with handle:
        reader = csv.DictReader(handle)
        fieldnames = reader.fieldnames or []
        missing = [name for name in ("model", "size_gb") if name not in fieldnames]
        if missing:
            raise PullError("%s has no %s column(s); refusing to use it"
                            % (path, ", ".join(missing)))
        rows = []
        for line_no, row in enumerate(reader, start=2):
            if None in row:
                raise PullError("%s line %d has more fields than the header"
                                % (path, line_no))
            rows.append({name: ("" if row.get(name) is None else row.get(name))
                         for name in fieldnames})
    return fieldnames, rows


def parse_row_size(value):
    try:
        size = Decimal(str(value or "").strip())
    except InvalidOperation:
        return None
    return size if size.is_finite() and size >= 0 else None


def select_models(rows, budget):
    """Leading rows whose cumulative size fits the budget.

    The sheet is sorted smallest-first, so selection stops at the first model
    that would take the total over budget. Rows with no readable size are
    skipped (they cannot be tallied) and reported by the caller.
    Returns (selected [(model, size)], unsized_skipped).
    """
    selected = []
    unsized = 0
    cumulative = Decimal(0)
    for row in rows:
        size = parse_row_size(row.get("size_gb"))
        if size is None:
            unsized += 1
            continue
        if cumulative + size > budget:
            break
        cumulative += size
        selected.append((unprotected(row.get("model")), size))
    return selected, unsized, cumulative


def read_recorded(path):
    """Set of normalized names already in the loaded-models record file."""
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError:
        return set()
    except OSError as exc:
        raise PullError("cannot read %s: %s" % (path, exc)) from None
    seen = set()
    for line in text.splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            seen.add(base_name(name))
    return seen


def record_loaded(path, seen, model):
    """Append a model name once; True when it was newly recorded."""
    key = base_name(model)
    if not key or key in seen:
        return False
    try:
        path.parent.mkdir(parents=True, exist_ok=True)
        with path.open("a", encoding="utf-8", newline="\n") as handle:
            handle.write(model.strip() + "\n")
    except OSError as exc:
        print("    warning: could not record %s in %s (%s)"
              % (model, path, exc), file=sys.stderr)
        return False
    seen.add(key)
    return True


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Pull and load the smallest don't-have models that fit a "
                    "size budget (asked interactively, default 1G).")
    parser.add_argument("size_gb", nargs="?", default=None, metavar="SIZE_GB",
                        help="Download budget; acts as the default in the "
                             "size prompt (1G when omitted). Accepts 1, 1.5, "
                             "500m, 2tb.")
    parser.add_argument("--in", dest="source",
                        default=str(Path("catalogs") / "ollama-sorted.csv"),
                        help="sorted spreadsheet to take models from; relative "
                             "paths resolve next to this script "
                             "(default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--loaded-out", default="new-models-loaded.txt",
                        help="where verified-loaded models are recorded, one "
                             "per line; earlier names are kept "
                             "(default: %(default)s).")
    parser.add_argument("--keep-loaded", action="store_true",
                        help="Leave each model resident after loading it "
                             "(default: unload it again).")
    parser.add_argument("--yes", action="store_true",
                        help="Do not ask before pulling.")
    parser.add_argument("--dry-run", action="store_true",
                        help="Show the selection for the budget, pull nothing.")
    args = parser.parse_args(argv)

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    loaded_out = Path(args.loaded_out)
    if not loaded_out.is_absolute():
        loaded_out = SCRIPT_DIR / loaded_out

    # Validate the prompt default before asking, so a bad argument fails fast.
    default_text = "1"
    if args.size_gb is not None:
        parsed_default = parse_size_gb(args.size_gb)
        if parsed_default is None:
            print("error: '%s' is not a size. Use a number of gigabytes such "
                  "as 1, 1.5, 500m or 2tb." % args.size_gb, file=sys.stderr)
            return 2
        default_text = format_decimal(parsed_default)

    try:
        _fields, rows = read_rows(source)
    except PullError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1

    budget = ask_size(default_text)
    selected, unsized, total = select_models(rows, budget)

    print("")
    print("Budget           : %s GB" % format_decimal(budget))
    print("Selected         : %d model(s), %s GB total"
          % (len(selected), format_decimal(total)))
    if unsized:
        print("Without a size   : %d row(s) skipped (cannot be tallied)" % unsized)
    for model, size in selected[:20]:
        print("  %-44s %s GB" % (model, format_decimal(size)))
    if len(selected) > 20:
        print("  ... and %d more" % (len(selected) - 20))

    if not selected:
        print("Nothing fits: no model is small enough for a %s GB budget."
              % format_decimal(budget))
        return 0
    if args.dry_run:
        print("(dry run - nothing pulled or loaded)")
        return 0
    if not args.yes:
        answer = ask("Pull and load %d model(s) (%s GB)? [Y/n] "
                     % (len(selected), format_decimal(total)))
        if answer.strip().lower() in ("n", "no"):
            print("Nothing pulled.")
            return 0

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
    except PullError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    try:
        recorded_seen = read_recorded(loaded_out)
    except PullError as exc:
        print("error: %s" % exc, file=sys.stderr)
        return 1
    recorded_new = 0
    recorded_failed_new = 0

    print("")
    pulled = []
    failures = []
    for position, (model, _size) in enumerate(selected, start=1):
        print("[%d/%d] %s" % (position, len(selected), model), flush=True)
        resolved = None
        try:
            pull(api, model)
            inventory = installed_models(api)
            resolved = resolve_installed(model, inventory)
            if not resolved:
                raise PullError("pull finished but the model is not in /api/tags")
            try:
                http_json(api + "/api/generate", method="POST", timeout=600,
                          body={"model": resolved, "prompt": "", "keep_alive": 60})
                if not is_loaded(resolved, api_residency(api)):
                    raise PullError("the model did not appear in /api/ps after loading")
            except PullError as exc:
                if "does not support" in str(exc).lower():
                    # Installed fine but cannot generate (e.g. an embedding
                    # model that slipped into the sheet): not a failed pull.
                    print("    installed, but not loadable with generate (%s)" % exc,
                          flush=True)
                    pulled.append(model)
                    continue
                raise
            print("    installed and loaded%s"
                  % ("" if not args.keep_loaded else " (kept loaded)"), flush=True)
            pulled.append(model)
            # Verified in /api/ps above: keep a durable copy as we go.
            if record_loaded(loaded_out, recorded_seen, resolved):
                recorded_new += 1
            if not args.keep_loaded:
                unload(api, resolved)
        except PullError as exc:
            failures.append((model, str(exc)))
            print("    FAILED: %s" % exc, file=sys.stderr, flush=True)
            # Keep the failed attempt in the record: update-model-lists
            # clears verified-loaded names after filing them and leaves
            # only the ones that did not load.
            if record_loaded(loaded_out, recorded_seen, model):
                recorded_failed_new += 1
            if resolved and not args.keep_loaded:
                unload(api, resolved)

    if not args.keep_loaded:
        unload_leftovers(api, [model for model, _ in selected])

    print("")
    print("Pulled and loaded: %d of %d (%s GB)"
          % (len(pulled), len(selected), format_decimal(total)))
    print("Recorded loaded  : +%d new (%d total in %s)"
          % (recorded_new, len(recorded_seen), loaded_out))
    if recorded_failed_new:
        print("Recorded failed  : +%d new (kept for the next run)" % recorded_failed_new)
    if failures:
        print("Failed           : %d (noted above; the run continues)"
              % len(failures), file=sys.stderr)
        for model, reason in failures:
            print("  %s: %s" % (model, reason), file=sys.stderr)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Models already pulled stay pulled.",
              file=sys.stderr)
        sys.exit(130)
