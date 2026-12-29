#!/usr/bin/env python3
"""Small restricted HTTP endpoint server for the NIAH installer VM test.

Serves files from --root (the staged installer/boot files) and accepts guest
result uploads under /result/<test-id> (POST JSON or GET ?data=<base64url>).
Results are stored in <root>/incoming/<test-id>.json.
"""
import argparse
import base64
import json
import mimetypes
import re
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, unquote, urlparse

SAFE_ID = re.compile(r"^[A-Za-z0-9._-]{1,120}$")
MAX_UPLOAD = 5 * 1024 * 1024


class Server(ThreadingHTTPServer):
    allow_reuse_address = True
    daemon_threads = True

    def __init__(self, addr, handler, root):
        super().__init__(addr, handler)
        self.root = Path(root).resolve()
        self.incoming = self.root / "incoming"
        self.incoming.mkdir(parents=True, exist_ok=True)


class Handler(BaseHTTPRequestHandler):
    server_version = "NiahTestServer/1.0"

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

    def _store_result(self, test_id, raw):
        if not SAFE_ID.match(test_id):
            return self.send_bytes(400, "bad test id\n")
        try:
            parsed = json.loads(raw.decode("utf-8"))
        except Exception as exc:
            return self.send_bytes(400, "bad JSON: %s\n" % exc)
        if not isinstance(parsed, dict):
            return self.send_bytes(400, "result must be a JSON object\n")
        target = self.server.incoming / (test_id + ".json")
        target.write_bytes(raw)
        print("[result] stored %s (%d bytes)" % (target.name, len(raw)), flush=True)
        return self.send_bytes(200, "stored %s (%d bytes)\n" % (target.name, len(raw)))

    def do_GET(self):
        parsed = urlparse(self.path)
        path = unquote(parsed.path)
        if path == "/health":
            return self.send_bytes(200, "ok\n")
        if path.startswith("/result/"):
            test_id = path[len("/result/"):].strip("/")
            query = parse_qs(parsed.query)
            if "data" not in query:
                return self.send_bytes(404, "nothing stored under this GET URL\n")
            try:
                raw_b64 = query["data"][0]
                raw = base64.urlsafe_b64decode(raw_b64 + "=" * (-len(raw_b64) % 4))
            except Exception as exc:
                return self.send_bytes(400, "bad data: %s\n" % exc)
            return self._store_result(test_id, raw)
        rel = path.lstrip("/")
        if not rel:
            return self.send_bytes(404, "not found\n")
        parts = Path(rel).parts
        if ".." in parts or any(part.startswith(".") for part in parts):
            return self.send_bytes(404, "not found\n")
        target = (self.server.root / rel).resolve()
        try:
            target.relative_to(self.server.root)
        except ValueError:
            return self.send_bytes(404, "not found\n")
        if not target.is_file():
            return self.send_bytes(404, "not found: /%s\n" % rel)
        ctype = mimetypes.guess_type(target.name)[0] or "application/octet-stream"
        if target.suffix.lower() in (".ps1", ".sh", ".py", ".txt", ".json", ".md"):
            ctype = "text/plain; charset=utf-8"
        return self.send_bytes(200, target.read_bytes(), ctype)

    def do_POST(self):
        parsed = urlparse(self.path)
        path = unquote(parsed.path)
        if not path.startswith("/result/"):
            return self.send_bytes(404, "not found\n")
        test_id = path[len("/result/"):].strip("/")
        try:
            length = int(self.headers.get("Content-Length", "0"))
        except ValueError:
            length = 0
        if length <= 0 or length > MAX_UPLOAD:
            return self.send_bytes(400, "bad content length\n")
        raw = self.rfile.read(length)
        return self._store_result(test_id, raw)


def main(argv=None):
    parser = argparse.ArgumentParser(description="NIAH installer test HTTP server")
    parser.add_argument("--bind", required=True)
    parser.add_argument("--port", type=int, default=8765)
    parser.add_argument("--root", required=True)
    args = parser.parse_args(argv)
    root = Path(args.root).resolve()
    root.mkdir(parents=True, exist_ok=True)
    server = Server((args.bind, args.port), Handler, root)
    print("NIAH test server: http://%s:%d/ (root %s)" % (args.bind, args.port, root), flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("Stopped.", flush=True)
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
