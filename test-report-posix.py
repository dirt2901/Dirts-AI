#!/usr/bin/env python3
"""Collect installer-test result on Linux/GhostBSD and upload it to the host."""
import argparse
import base64
import json
import os
import subprocess
import sys
import urllib.parse
import urllib.request
from datetime import datetime, timezone


def iso_utc(epoch):
    try:
        return datetime.fromtimestamp(float(epoch), timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    except Exception:
        return ""


def read_tail(path, limit=60, max_line=300):
    lines = []
    try:
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            raw = fh.read().splitlines()
        for line in raw[-limit:]:
            lines.append(line[:max_line])
    except OSError:
        pass
    return lines


def upload(base, test_id, raw):
    url = base.rstrip("/") + "/result/" + urllib.parse.quote(test_id, safe="")
    data = raw.encode("utf-8")
    try:
        req = urllib.request.Request(url, data=data, headers={"Content-Type": "application/json"}, method="POST")
        with urllib.request.urlopen(req, timeout=15) as resp:
            if 200 <= resp.status < 300:
                return True
    except Exception:
        pass
    try:
        b64 = base64.urlsafe_b64encode(data).decode("ascii").rstrip("=")
        with urllib.request.urlopen(url + "?data=" + urllib.parse.quote(b64, safe=""), timeout=15) as resp:
            return 200 <= resp.status < 300
    except Exception:
        return False


def main(argv=None):
    parser = argparse.ArgumentParser()
    parser.add_argument("--base", required=True)
    parser.add_argument("--vm", required=True)
    parser.add_argument("--test-id", required=True)
    parser.add_argument("--guest-os", required=True)
    parser.add_argument("--installer", required=True)
    parser.add_argument("--log", required=True)
    parser.add_argument("--exit-code", type=int, required=True)
    parser.add_argument("--timed-out", type=int, default=0)
    parser.add_argument("--started", required=True)
    parser.add_argument("--finished", required=True)
    parser.add_argument("--home", default=os.path.expanduser("~"))
    parser.add_argument("--work", required=True)
    args = parser.parse_args(argv)

    home = args.home
    candidates = [
        os.path.join(home, ".local", "share", "niah"),
        os.path.join(home, "Library", "Application Support", "niah"),
    ]
    installed_dir = ""
    for cand in candidates:
        if os.path.isfile(os.path.join(cand, "install.json")):
            installed_dir = cand
            break
    installed = bool(installed_dir) and os.path.isfile(os.path.join(installed_dir, "niah.py"))

    post_check = ""
    post_check_ok = False
    wrapper = os.path.join(home, ".local", "bin", "niah")
    cmd = None
    if os.path.isfile(wrapper):
        cmd = [wrapper, "--version"]
    elif installed:
        cmd = [sys.executable, os.path.join(installed_dir, "niah.py"), "--version"]
    if cmd:
        try:
            proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=30)
            text = proc.stdout.decode("utf-8", errors="replace").strip()
            post_check = " | ".join(text.splitlines())[:300]
            post_check_ok = ("niah" in text.lower()) and proc.returncode == 0
        except Exception as exc:
            post_check = "post-check error: %s" % exc

    try:
        duration = round(float(args.finished) - float(args.started), 2)
    except Exception:
        duration = 0.0
    timed_out = bool(args.timed_out)
    if timed_out:
        status = "timeout"
    elif args.exit_code == 0 and installed and post_check_ok:
        status = "pass"
    else:
        status = "fail"

    result = {
        "test_id": args.test_id,
        "vm": args.vm,
        "guest_os": args.guest_os,
        "installer": args.installer,
        "exit_code": args.exit_code,
        "timed_out": timed_out,
        "installed": installed,
        "installed_dir": installed_dir,
        "post_check": post_check,
        "post_check_ok": post_check_ok,
        "started_at": iso_utc(args.started),
        "finished_at": iso_utc(args.finished),
        "duration_s": duration,
        "status": status,
        "output_tail": read_tail(args.log),
    }
    raw = json.dumps(result, indent=2)
    try:
        with open(os.path.join(args.work, "result.json"), "w", encoding="utf-8") as fh:
            fh.write(raw + "\n")
    except OSError:
        pass
    uploaded = upload(args.base, args.test_id, raw)
    print("NIAH_TEST_RESULT status=%s exit_code=%s uploaded=%s" % (status, args.exit_code, uploaded))
    if not uploaded:
        print("NIAH_TEST_ERROR result upload failed")
        return 2
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except SystemExit:
        raise
    except Exception as exc:
        print("NIAH_TEST_ERROR report script error: %s" % exc)
        sys.exit(1)
