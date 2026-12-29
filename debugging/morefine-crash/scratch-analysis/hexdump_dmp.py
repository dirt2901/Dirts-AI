from pathlib import Path
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
def dump(off, n):
    for o in range(off, off+n, 16):
        chunk=b[o:o+16]
        hx=" ".join(f"{x:02x}" for x in chunk)
        asc="".join(chr(x) if 32<=x<127 else "." for x in chunk)
        print(f"{o:06x}  {hx:<47}  {asc}")
dump(0x18f00, 0x340)
