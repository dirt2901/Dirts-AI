from pathlib import Path
import re
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
for s in ["ntoskrnl.exe","amdkmdag.sys","stornvme.sys"]:
    u=s.encode("utf-16-le")
    idxs=[m.start() for m in re.finditer(re.escape(u), b)]
    print("utf16", s, len(idxs), [hex(i) for i in idxs[:10]])
for s in [b"ntoskrnl", b"amdkmdag", b"stornvme"]:
    idxs=[m.start() for m in re.finditer(re.escape(s), b)]
    print("ascii", s, len(idxs), [hex(i) for i in idxs[:10]])
