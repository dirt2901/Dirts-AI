#!/usr/bin/env python3
"""Install and pre-load the models in models-to-install.txt.

For each name in the list:
  1. pull it through the API (nothing is pulled from anywhere else),
  2. check that it really appears in the installed inventory,
  3. load it with an empty request and confirm it shows up in /api/ps,
  4. unload it again (unless --keep-loaded), so a long list does not fill memory.

Successful models are written to new-models-installed.txt as they finish, so an
interrupted run keeps its progress. A model that cannot be pulled or loaded is
printed with the server's own error, counted under "Failed", and the run
continues with the next name: the pipeline goes on to the model-list steps, and
whatever is left resident from this run is unloaded at the end (unless
--keep-loaded). Only problems that stop the whole run - Ollama not answering, an
unreadable model list, an output file that cannot be written - exit 1.

Usage:
    python3 load-ollama-new-models.py
    python3 load-ollama-new-models.py --list models-to-install.txt --yes
    python3 load-ollama-new-models.py --keep-loaded --yes

Launchers for each platform:
    load-ollama-new-models.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import math
import sys
import time
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
REGISTRY = "https://registry.ollama.ai"


def manifest_is_mlx_only(name):
    """Decide from the registry manifest, before any download.

    GGUF models carry one application/vnd.ollama.image.model layer; MLX /
    new-engine models carry many .tensor layers and no .model layer (and
    sometimes runner="mlx"). Returns True (MLX-only), False (GGUF) or None
    (manifest unreadable - fall back to pulling and the runtime check).
    """
    base, _, tag = name.partition(":")
    tag = tag or "latest"
    path = base if "/" in base else "library/" + base
    url = "%s/v2/%s/manifests/%s" % (REGISTRY, path, tag)
    req = request.Request(url, headers={
        "Accept": "application/vnd.docker.distribution.manifest.v2+json"})
    try:
        with OPENER.open(req, timeout=20) as response:
            manifest = json.loads(response.read().decode("utf-8"))
    except Exception:
        return None
    if not isinstance(manifest, dict):
        return None
    if str(manifest.get("runner") or "").lower() == "mlx":
        return True
    kinds = [str(layer.get("mediaType") or "")
             for layer in manifest.get("layers") or []
             if isinstance(layer, dict)]
    if any(kind.endswith(".model") for kind in kinds):
        return False
    if any(kind.endswith(".tensor") for kind in kinds):
        return True
    return None


class LoadError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())


def resolve_endpoint(text, allow_remote):
    uri = parse.urlsplit(text)
    if not uri.scheme or not uri.netloc:
        raise LoadError("Invalid --api value '%s'. Expected a full URL such as "
                        "http://127.0.0.1:11434" % text)
    if uri.scheme.lower() not in ("http", "https"):
        raise LoadError("Invalid --api scheme '%s'. Only http and https are "
                        "supported." % uri.scheme)
    if uri.path not in ("", "/") or uri.query or uri.fragment:
        raise LoadError("Invalid --api value '%s'. Give only the base URL." % text)
    host = uri.hostname or ""
    loopback = host.lower() == "localhost"
    if not loopback:
        try:
            loopback = ipaddress.ip_address(host).is_loopback
        except ValueError:
            loopback = False
    if not loopback and not allow_remote:
        raise LoadError("Refusing a non-loopback endpoint '%s'. Pass "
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
        raise LoadError(("HTTP %s %s" % (exc.code, exc.reason))
                        + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise LoadError(str(getattr(exc, "reason", exc))) from None
    except ValueError:
        raise LoadError("the response from %s was not JSON" % url) from None


def http_stream(url, body, timeout=300):
    """Yield decoded NDJSON lines from a streaming POST."""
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
        raise LoadError(("HTTP %s %s" % (exc.code, exc.reason))
                        + (": " + detail if detail else "")) from None
    except (error.URLError, TimeoutError, OSError) as exc:
        raise LoadError(str(getattr(exc, "reason", exc))) from None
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
    if not isinstance(payload, dict) or "models" not in payload:
        raise LoadError("no 'models' field in the inventory answer")
    models = payload["models"]
    if models is None or not isinstance(models, list):
        raise LoadError("the inventory answer has no usable models list")
    names = []
    for entry in models:
        if not isinstance(entry, dict) or not isinstance(entry.get("name"), str):
            raise LoadError("the inventory answer has a malformed entry")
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


def api_residency(api):
    payload = http_json(api + "/api/ps", timeout=10)
    if not isinstance(payload, dict) or not isinstance(payload.get("models"), list):
        raise LoadError("the residency answer is malformed")
    return payload["models"]


def base_name(name):
    base = name.strip().lower()
    return base[:-len(":latest")] if base.endswith(":latest") else base


def is_loaded(name, loaded):
    base = base_name(name)
    for entry in loaded:
        if base_name(str(entry.get("name", ""))) == base:
            return True
    return False


def pull(api, model):
    """Stream the pull, showing progress; raise LoadError with the server text."""
    completed = {}
    totals = {}
    last_percent = -1
    last_status = ""
    for event in http_stream(api + "/api/pull", {"model": model, "stream": True}):
        if event.get("error"):
            raise LoadError(str(event["error"]))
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


def wait_gone(api, model, seconds=20):
    deadline = time.monotonic() + seconds
    failures = 0
    while time.monotonic() < deadline:
        try:
            loaded = api_residency(api)
        except LoadError:
            failures += 1
            if failures >= 3:
                return False
            time.sleep(0.6)
            continue
        failures = 0
        if not is_loaded(model, loaded):
            return True
        time.sleep(0.4)
    return False


def unload_leftovers(api, names):
    """Unload anything from this run that is still resident.

    A model that loaded but whose confirmation failed would otherwise stay in
    memory for good. This is best effort: a model that will not unload is
    reported, not treated as a reason to stop the run.
    """
    wanted = {base_name(name) for name in names}
    try:
        resident = api_residency(api)
    except LoadError as exc:
        print("    note: could not check which models are still loaded (%s)" % exc,
              file=sys.stderr)
        return
    for entry in resident:
        name = str(entry.get("name") or "")
        if not name or base_name(name) not in wanted:
            continue
        try:
            http_json(api + "/api/generate", method="POST", timeout=120,
                      body={"model": name, "keep_alive": 0})
        except LoadError as exc:
            print("    warning: could not unload %s (%s)" % (name, exc),
                  file=sys.stderr)
        else:
            print("    unloaded leftover: %s" % name, flush=True)


def read_model_list(path):
    names = []
    for line in path.read_text(encoding="utf-8").splitlines():
        name = line.split("#", 1)[0].strip()
        if name:
            names.append(name)
    return names


def ask(question):
    try:
        return input(question)
    except EOFError:
        return ""


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Install and pre-load the models listed in "
                    "models-to-install.txt, recording the ones that work in "
                    "new-models-installed.txt.")
    parser.add_argument("--list", dest="source", default="models-to-install.txt",
                        help="models to install; relative paths resolve next to "
                             "this script (default: %(default)s).")
    parser.add_argument("--out", default="new-models-installed.txt",
                        help="where successful models are recorded "
                             "(default: %(default)s).")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--keep-loaded", action="store_true",
                        help="Leave each model resident after checking it "
                             "(default: unload it again).")
    parser.add_argument("--yes", action="store_true",
                        help="Do not ask before starting the installs.")
    args = parser.parse_args(argv)

    try:
        api = resolve_endpoint(args.api, args.allow_remote)
        http_json(api + "/api/version", timeout=5)
    except LoadError as exc:
        print("error: Ollama is not answering on %s (%s). Start it with "
              "'ollama serve' and try again." % (args.api, exc), file=sys.stderr)
        return 1

    source = Path(args.source)
    if not source.is_absolute():
        source = SCRIPT_DIR / source
    out = Path(args.out)
    if not out.is_absolute():
        out = SCRIPT_DIR / out
    if not source.is_file():
        print("error: model list not found: %s" % source, file=sys.stderr)
        return 1
    names = read_model_list(source)
    if not names:
        print("error: %s has no model names" % source, file=sys.stderr)
        return 1

    if not args.yes:
        answer = ask("Install and load %d models from %s? [Y/n] "
                     % (len(names), source.name))
        if answer.strip().lower() in ("n", "no"):
            return 0

    try:
        out.parent.mkdir(parents=True, exist_ok=True)
        handle = out.open("w", encoding="utf-8", newline="\n")
    except OSError as exc:
        print("error: cannot write %s: %s" % (out, exc), file=sys.stderr)
        return 1

    installed_ok = []
    failures = []
    mlx_skipped = []
    try:
        known_installed = installed_models(api)
    except LoadError:
        known_installed = []
    with handle:
        for position, model in enumerate(names, start=1):
            label = "[%d/%d] %s" % (position, len(names), model)
            print(label, flush=True)
            load_note = ""
            # Before downloading anything: the registry manifest says whether
            # this is a GGUF model (runs everywhere) or a tensor/MLX build
            # (needs the MLX runtime). On Windows/Linux an MLX-only model is
            # skipped here, so it is never pulled and never errors at load.
            if sys.platform != "darwin" and not resolve_installed(model, known_installed):
                if manifest_is_mlx_only(model) is True:
                    mlx_skipped.append(model)
                    print("    skipped before download: MLX-only model, not "
                          "supported on this machine", flush=True)
                    continue
            try:
                pull(api, model)
                inventory = installed_models(api)
                resolved = resolve_installed(model, inventory)
                if not resolved:
                    raise LoadError("pull finished but the model is not in /api/tags")
                try:
                    http_json(api + "/api/generate", method="POST", timeout=600,
                              body={"model": resolved, "prompt": "", "keep_alive": 60})
                    if not is_loaded(resolved, api_residency(api)):
                        raise LoadError("the model did not appear in /api/ps after loading")
                except LoadError as exc:
                    text = str(exc).lower()
                    # An MLX-only model cannot run on a machine without the MLX
                    # runtime (Windows, Linux). It is a platform mismatch, not a
                    # broken install: report it, keep it out of the lists, and
                    # do not fail the run.
                    if "requires mlx" in text or "mlx runtime" in text:
                        mlx_skipped.append(model)
                        print("    skipped: MLX-only model, not supported on this "
                              "machine (it stays installed; remove it with "
                              "'ollama rm %s')" % resolved, flush=True)
                        continue
                    # Embedding-style models install fine but reject generate
                    # (or chat); that is not a failed install.
                    if "does not support" not in text:
                        raise
                    load_note = "not pre-loadable with generate"
                    print("    note: installed, but %s" % load_note, flush=True)
                if not load_note and not args.keep_loaded:
                    http_json(api + "/api/generate", method="POST", timeout=120,
                              body={"model": resolved, "keep_alive": 0})
                    if not wait_gone(api, resolved):
                        print("    warning: %s did not unload within 20s" % resolved,
                              file=sys.stderr)
            except LoadError as exc:
                failures.append((model, str(exc)))
                print("    FAILED: %s" % exc, file=sys.stderr, flush=True)
                continue
            installed_ok.append(model)
            handle.write(model + "\n")
            handle.flush()
            if load_note:
                print("    installed (%s)" % load_note, flush=True)
            else:
                print("    installed and loaded%s"
                      % ("" if not args.keep_loaded else " (kept loaded)"), flush=True)

    # Unload anything this run left resident, including a model whose load
    # check failed: it must not sit in memory after the script moves on.
    if not args.keep_loaded:
        unload_leftovers(api, names)

    print("")
    print("Installed and loaded: %d of %d" % (len(installed_ok), len(names)))
    if mlx_skipped:
        print("Skipped (MLX-only)  : %d (%s)"
              % (len(mlx_skipped), ", ".join(mlx_skipped)))
    print("Written to          : %s" % out)
    if failures:
        print("Failed              : %d (noted above; the run continues)"
              % len(failures), file=sys.stderr)
        for model, reason in failures:
            print("  %s: %s" % (model, reason), file=sys.stderr)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except KeyboardInterrupt:
        print("\nInterrupted. Models already written to the installed list are kept.",
              file=sys.stderr)
        sys.exit(130)
