#!/usr/bin/env python3
"""Step-3 restricted HTTP endpoint server for VM grading debug/full runs."""
import argparse
import base64
import json
import mimetypes
import re
import sys
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, unquote, urlparse

SAFE_ID = re.compile(r"^[A-Za-z0-9._-]{1,120}$")
MAX_UPLOAD = 50 * 1024 * 1024


class Server(ThreadingHTTPServer):
    allow_reuse_address = True
    daemon_threads = True

    def __init__(self, addr, handler, root):
        super().__init__(addr, handler)
        self.root = Path(root).resolve()


class Handler(BaseHTTPRequestHandler):
    server_version = "Step3Http/1.0"

    def log_message(self, fmt, *args):
        stamp = datetime.now().strftime("%H:%M:%S")
        print("[%s] %s" % (stamp, fmt % args), flush=True)

    def send_bytes(self, code, body=b"", ctype="text/plain; charset=utf-8"):
        if isinstance(body, str):
            body = body.encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def _safe_target(self, relative):
        target = (self.server.root / relative).resolve()
        try:
            target.relative_to(self.server.root)
        except ValueError:
            return None
        return target

    def do_GET(self):
        parsed = urlparse(self.path)
        path = unquote(parsed.path)

        if path == "/health":
            return self.send_bytes(200, "ok\n")

        if path == "/endpoints":
            info = {
                "health": "/health",
                "boot_windows": "/boot.ps1",
                "boot_posix": "/boot.sh",
                "payload": "/payload.tgz",
                "result_upload": "POST /result/<test-id>",
                "result_query": "GET /result/<test-id>?data=<base64url-json>",
                "root": str(self.server.root),
            }
            return self.send_bytes(200, json.dumps(info, indent=2) + "\n", "application/json")

        # Small GET fallback upload: /result/<id>?data=<base64url(json)>
        if path.startswith("/result/"):
            test_id = path[len("/result/"):].strip("/")
            if not SAFE_ID.match(test_id):
                return self.send_bytes(400, "bad test id\n")
            query = parse_qs(parsed.query)
            if "data" not in query:
                return self.send_bytes(404, "nothing stored under this GET URL\n")
            try:
                raw_b64 = query["data"][0]
                raw = base64.urlsafe_b64decode(raw_b64 + "=" * (-len(raw_b64) % 4))
                json.loads(raw.decode("utf-8"))
                incoming = self.server.root / "incoming"
                incoming.mkdir(parents=True, exist_ok=True)
                target = incoming / (test_id + ".json")
                target.write_bytes(raw)
                return self.send_bytes(200, "stored %s (%d bytes)\n" % (target.name, len(raw)))
            except Exception as exc:
                return self.send_bytes(400, "bad data: %s\n" % exc)

        # Known bootstrap/payload names and normal files under the HTTP root.
        rel = path.lstrip("/")
        if not rel:
            return self.send_bytes(404, "not found\n")
        parts = Path(rel).parts
        if ".." in parts or any(part.startswith(".") for part in parts):
            return self.send_bytes(404, "not found\n")
        target = self._safe_target(rel)
        if target is None or not target.is_file():
            return self.send_bytes(404, "not found: /%s\n" % rel)
        ctype = mimetypes.guess_type(target.name)[0] or "application/octet-stream"
        if target.suffix.lower() in (".ps1", ".sh", ".txt", ".json", ".md"):
            ctype = "text/plain; charset=utf-8"
        return self.send_bytes(200, target.read_bytes(), ctype)

    def do_POST(self):
        parsed = urlparse(self.path)
        path = unquote(parsed.path)
        if not path.startswith("/result/"):
            return self.send_bytes(404, "not found\n")
        test_id = path[len("/result/"):].strip("/")
        if not SAFE_ID.match(test_id):
            return self.send_bytes(400, "bad test id\n")
        try:
            length = int(self.headers.get("Content-Length", "0"))
        except ValueError:
            length = 0
        if length <= 0 or length > MAX_UPLOAD:
            return self.send_bytes(400, "bad content length\n")
        body = self.rfile.read(length)
        ctype = (self.headers.get("Content-Type") or "").split(";")[0].strip().lower()
        ext = {
            "application/json": ".json",
            "application/gzip": ".tgz",
            "application/x-gzip": ".tgz",
            "application/zip": ".zip",
        }.get(ctype, ".bin")
        incoming = self.server.root / "incoming"
        incoming.mkdir(parents=True, exist_ok=True)
        target = incoming / (test_id + ext)
        target.write_bytes(body)
        return self.send_bytes(200, "stored %s (%d bytes)\n" % (target.name, len(body)))


def main(argv=None):
    parser = argparse.ArgumentParser(description="Step-3 restricted HTTP endpoint server")
    parser.add_argument("--bind", required=True)
    parser.add_argument("--port", type=int, default=8765)
    parser.add_argument("--root", required=True)
    args = parser.parse_args(argv)

    root = Path(args.root).resolve()
    root.mkdir(parents=True, exist_ok=True)
    (root / "incoming").mkdir(exist_ok=True)
    server = Server((args.bind, args.port), Handler, root)
    print("Step-3 endpoint server: http://%s:%d/ (root %s)" % (args.bind, args.port, root), flush=True)
    print("  health   : http://%s:%d/health" % (args.bind, args.port), flush=True)
    print("  endpoints: http://%s:%d/endpoints" % (args.bind, args.port), flush=True)
    print("  incoming : %s" % (root / "incoming"), flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("Stopped.", flush=True)
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
