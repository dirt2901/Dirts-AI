#!/usr/bin/env python3
"""Install and pre-load the models in models-to-install.txt.

For each name in the list:
  1. pull it through the API (nothing is pulled from anywhere else),
  2. check that it really appears in the installed inventory,
  3. load it with an empty request and confirm it shows up in /api/ps,
  4. unload it again (unless --keep-loaded), so a long list does not fill memory.

Two kinds of model are not chat models and are weeded out by reading the
registry before anything is downloaded, the same way MLX-only builds are:
embedding models (they answer /api/embed, not chat) and decision models. The
registry manifest and the first bytes of the model file say so: GGUF metadata
with <architecture>.pooling_type or <architecture>.decision.type, or a config
blob that declares its capabilities. A model whose answer is unreadable is
pulled as usual, and after the pull Ollama itself is asked (/api/show); a model
that then reports no "completion" capability is noted and left out of the
lists, and when Ollama names it an embedding or decision model and this run
pulled it, it is removed again so it can never reach them. Every weeded model
is also recorded in weeded-models.txt (names from earlier runs are kept), so
remove-weeded-models.py can uninstall anything an older run left installed.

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
    python3 load-ollama-new-models.py --registry https://registry.ollama.ai

Launchers for each platform:
    load-ollama-new-models.bat / .sh / .mac
"""
import argparse
import ipaddress
import json
import math
import struct
import sys
import time
from pathlib import Path
from urllib import error, parse, request

SCRIPT_DIR = Path(__file__).resolve().parent
REGISTRY = "https://registry.ollama.ai"
GGUF_HEAD = 64 * 1024


def registry_ref(name):
    """'qwen3:8b' -> ('library/qwen3', '8b'); 'me/m:tag' -> ('me/m', 'tag')."""
    base, _, tag = name.partition(":")
    tag = tag or "latest"
    path = base if "/" in base else "library/" + base
    return path, tag


def fetch_manifest(name, registry):
    """The registry manifest for a model, or None when it cannot be read."""
    path, tag = registry_ref(name)
    url = "%s/v2/%s/manifests/%s" % (registry, path, tag)
    req = request.Request(url, headers={
        "Accept": "application/vnd.docker.distribution.manifest.v2+json"})
    try:
        with OPENER.open(req, timeout=20) as response:
            manifest = json.loads(response.read().decode("utf-8"))
    except Exception:
        return None
    return manifest if isinstance(manifest, dict) else None


def manifest_is_mlx_only(manifest):
    """Decide from the registry manifest, before any download.

    GGUF models carry one application/vnd.ollama.image.model layer; MLX /
    new-engine models carry many .tensor layers and no .model layer (and
    sometimes runner="mlx"). Returns True (MLX-only), False (GGUF) or None
    (manifest unreadable - fall back to pulling and the runtime check).
    """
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


def model_layer_digests(manifest):
    return [str(layer.get("digest") or "")
            for layer in manifest.get("layers") or []
            if isinstance(layer, dict)
            and str(layer.get("mediaType") or "").endswith(".model")]


def fetch_blob_head(registry, path, digest, length=GGUF_HEAD):
    """The first bytes of a blob: GGUF metadata lives at the very start.

    The registry answers with a 307 to a storage URL, so this one request is
    allowed to follow that redirect (https only).
    """
    url = "%s/v2/%s/blobs/%s" % (registry, path, digest)
    req = request.Request(url, headers={"Range": "bytes=0-%d" % (length - 1)})
    try:
        with BLOB_OPENER.open(req, timeout=20) as response:
            return response.read(length)
    except Exception:
        return None


FIXED_SIZES = {0: 1, 1: 1, 2: 2, 3: 2, 4: 4, 5: 4, 6: 4, 7: 1,
               10: 8, 11: 8, 12: 8}


def _skip_gguf_value(raw, pos, vtype):
    if vtype in FIXED_SIZES:
        return pos + FIXED_SIZES[vtype]
    if vtype == 8:
        (length,) = struct.unpack_from("<Q", raw, pos)
        return pos + 8 + length
    if vtype == 9:
        (atype,) = struct.unpack_from("<I", raw, pos)
        (count,) = struct.unpack_from("<Q", raw, pos + 4)
        pos += 12
        if atype in FIXED_SIZES:
            return pos + FIXED_SIZES[atype] * count
        if atype == 8:
            for _ in range(count):
                (length,) = struct.unpack_from("<Q", raw, pos)
                pos += 8 + length
            return pos
        raise struct.error("unknown GGUF array type %s" % atype)
    raise struct.error("unknown GGUF value type %s" % vtype)


def gguf_keys(raw):
    """The metadata key names at the start of a GGUF file.

    Returns (keys, complete). complete is False when the bytes given ran out
    before the key list ended, so an absent key then means "not seen yet", not
    "not there". Returns (None, False) when the bytes are not a GGUF header.
    """
    if not raw or len(raw) < 24 or raw[:4] != b"GGUF":
        return None, False
    pos = 4
    (version,) = struct.unpack_from("<I", raw, pos)
    pos += 4
    if version < 2:
        return None, False
    pos += 8  # tensor count
    (count,) = struct.unpack_from("<Q", raw, pos)
    pos += 8
    keys = []
    try:
        for _ in range(count):
            (length,) = struct.unpack_from("<Q", raw, pos)
            pos += 8
            key = raw[pos:pos + length]
            if len(key) < length:
                raise struct.error("key cut short")
            pos += length
            keys.append(key.decode("utf-8", "replace"))
            (vtype,) = struct.unpack_from("<I", raw, pos)
            pos = _skip_gguf_value(raw, pos + 4, vtype)
    except struct.error:
        return keys, False
    return keys, True


def manifest_config_capabilities(registry, path, manifest):
    """The capabilities a config blob declares, or None when it declares none."""
    digest = str((manifest.get("config") or {}).get("digest") or "")
    if not digest:
        return None
    url = "%s/v2/%s/blobs/%s" % (registry, path, digest)
    req = request.Request(url, headers={"Accept": "application/json"})
    try:
        with BLOB_OPENER.open(req, timeout=20) as response:
            config = json.loads(response.read().decode("utf-8"))
    except Exception:
        return None
    if not isinstance(config, dict):
        return None
    capabilities = config.get("capabilities")
    if not isinstance(capabilities, list) or not capabilities:
        return None
    return [str(c).lower() for c in capabilities]


def manifest_is_non_chat(name, registry, manifest):
    """True when the registry says the model cannot chat; False; or None.

    Ollama itself only counts a GGUF model as chat-capable when its metadata
    has no <architecture>.pooling_type (that marks an embedding model) and no
    <architecture>.decision.type: those keys sit in the first kilobytes of the
    file, so the head of the model blob is enough and nothing is downloaded.
    manifest is the one already fetched for this name - None when it could not
    be read, which is one of the answers None gives here. When the head cannot
    be read either, the caller pulls the model and asks Ollama afterwards.
    """
    if not isinstance(manifest, dict):
        return None
    path, _tag = registry_ref(name)
    digests = model_layer_digests(manifest)
    if not digests:
        # No GGUF model layer (a tensor/new-engine build has none), so the
        # config blob is the only pre-download statement of what it can do.
        capabilities = manifest_config_capabilities(registry, path, manifest)
        if capabilities and "completion" not in capabilities:
            if "embedding" in capabilities or "decision" in capabilities:
                return True
        return None
    raw = fetch_blob_head(registry, path, digests[0])
    keys, complete = gguf_keys(raw)
    if keys is None:
        return None
    for key in keys:
        if key in ("pooling_type", "decision.type"):
            return True
        if key.endswith(".pooling_type") or key.endswith(".decision.type"):
            return True
    if complete:
        return False
    return None


class LoadError(Exception):
    pass


class _NoRedirect(request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise error.HTTPError(req.full_url, code,
                              "redirect to %s refused" % newurl, headers, fp)


class _BlobRedirect(request.HTTPRedirectHandler):
    """Blobs are served from a storage host after a 307, so follow it - but
    only to https, and never many hops."""

    max_redirections = 5

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        target = parse.urlsplit(newurl)
        if target.scheme.lower() != "https":
            raise error.HTTPError(req.full_url, code,
                                  "redirect to %s refused" % newurl, headers, fp)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


OPENER = request.build_opener(request.ProxyHandler({}), _NoRedirect())
BLOB_OPENER = request.build_opener(request.ProxyHandler({}), _BlobRedirect())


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
                raise LoadError("the response from %s was empty" % url)
            return json.loads(raw.decode("utf-8"))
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


def show_capabilities(api, model):
    """What Ollama says the installed model can do, or None when it will not say."""
    try:
        payload = http_json(api + "/api/show", method="POST", timeout=30,
                            body={"model": model})
    except LoadError:
        return None
    if not isinstance(payload, dict):
        return None
    capabilities = payload.get("capabilities")
    if not isinstance(capabilities, list) or not capabilities:
        # An empty or missing list means Ollama did not work it out; that is
        # not the same as "cannot chat" and must never remove anything.
        return None
    return [str(c).lower() for c in capabilities]


def uninstall(api, model):
    """Remove a model again; returns None on success, the reason on failure."""
    try:
        http_json(api + "/api/delete", method="DELETE", timeout=120,
                  body={"model": model}, allow_empty=True)
    except LoadError as exc:
        return str(exc)
    return None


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


def read_weeded(path):
    """Names already recorded as weeded; a missing file is an empty list."""
    try:
        return read_model_list(path)
    except FileNotFoundError:
        return []
    except OSError as exc:
        print("    note: could not read %s (%s)" % (path, exc), file=sys.stderr)
        return []


def write_weeded(path, names):
    """Merge weeded names into the file, keeping what is already there.

    Only the union is written, sorted, so a model weeded in an earlier run
    stays on record until the removal step deals with it. Returns True when
    the file is up to date, False when it could not be written.
    """
    merged = []
    seen = set()
    for name in names:
        key = base_name(name)
        if not key or key in seen:
            continue
        seen.add(key)
        merged.append(name.strip())
    merged.sort()
    lines = ["# Models load-ollama-new-models.py skipped because they cannot chat.",
             "# remove-weeded-models.py uninstalls any of them still installed.",
             ""]
    lines += merged
    text = "\n".join(lines) + "\n"
    try:
        if path.is_file():
            try:
                current = path.read_text(encoding="utf-8")
            except OSError:
                current = ""
            if current == text:
                return True
        path.write_text(text, encoding="utf-8")
    except OSError as exc:
        print("    warning: could not write %s (%s)" % (path, exc), file=sys.stderr)
        return False
    return True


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
    parser.add_argument("--weeded", default="weeded-models.txt",
                        help="where models skipped for having no chat support are "
                             "recorded for later removal (default: %(default)s). "
                             "Existing names are kept.")
    parser.add_argument("--api", default="http://127.0.0.1:11434",
                        help="Ollama base URL (default: %(default)s).")
    parser.add_argument("--allow-remote", action="store_true",
                        help="Permit a non-loopback --api.")
    parser.add_argument("--keep-loaded", action="store_true",
                        help="Leave each model resident after checking it "
                             "(default: unload it again).")
    parser.add_argument("--registry", default=REGISTRY,
                        help="registry asked before downloading (default: "
                             "%(default)s). Only used to read manifests and "
                             "model headers.")
    parser.add_argument("--yes", action="store_true",
                        help="Do not ask before starting the installs.")
    args = parser.parse_args(argv)

    registry = args.registry.strip().rstrip("/")
    if not registry.lower().startswith(("http://", "https://")):
        print("error: --registry must be an http:// or https:// URL (got %s)"
              % args.registry, file=sys.stderr)
        return 2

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
    weeded_path = Path(args.weeded)
    if not weeded_path.is_absolute():
        weeded_path = SCRIPT_DIR / weeded_path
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
    chat_skipped = []
    try:
        known_installed = installed_models(api)
    except LoadError:
        known_installed = []
    weeded_before = read_weeded(weeded_path)
    with handle:
        for position, model in enumerate(names, start=1):
            label = "[%d/%d] %s" % (position, len(names), model)
            print(label, flush=True)
            load_note = ""
            already_installed = resolve_installed(model, known_installed)
            # Before downloading anything the registry is asked what this model
            # is. A build that cannot chat - an embedding model or a decision
            # model - is skipped the same way an MLX-only build is: never
            # pulled, so it never fails later and never reaches the lists.
            manifest = None if already_installed else fetch_manifest(model, registry)
            if not already_installed:
                if manifest_is_non_chat(model, registry, manifest) is True:
                    chat_skipped.append(model)
                    print("    skipped before download: the model does not "
                          "support chat (embedding or decision model)",
                          flush=True)
                    continue
                if sys.platform != "darwin" and manifest_is_mlx_only(manifest) is True:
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
                # Ollama's own answer is the authority after the pull, and it
                # covers whatever the registry head could not settle.
                capabilities = show_capabilities(api, resolved)
                if capabilities is not None and "completion" not in capabilities:
                    chat_skipped.append(model)
                    print("    installed, but it does not support chat (%s)"
                          % (", ".join(capabilities) or "no capabilities"),
                          flush=True)
                    # Only an embedding or decision model is removed again; any
                    # other unconfirmed answer just stays out of the lists.
                    removable = ("embedding" in capabilities
                                 or "decision" in capabilities)
                    if not already_installed and removable:
                        problem = uninstall(api, resolved)
                        if problem is None:
                            print("    removed it again so it cannot reach the "
                                  "model lists", flush=True)
                        else:
                            print("    warning: could not remove it again (%s); "
                                  "it stays installed" % problem, file=sys.stderr)
                    continue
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
    if chat_skipped:
        print("Skipped (no chat)   : %d (%s)"
              % (len(chat_skipped), ", ".join(chat_skipped)))
    print("Written to          : %s" % out)
    if chat_skipped:
        # Keep the record across runs: a model weeded last week is still worth
        # removing if an old pull left it installed.
        recorded = weeded_before + chat_skipped
        if write_weeded(weeded_path, recorded):
            print("Weeded to           : %s (%d names)"
                  % (weeded_path,
                     len({base_name(n) for n in recorded if base_name(n)})))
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
