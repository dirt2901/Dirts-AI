from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
def dump(off,n):
    for o in range(off,off+n,16):
        c=b[o:o+16]
        print(f"{o:06x}  {c.hex(' '):<47}  {''.join(chr(x) if 32<=x<127 else '.' for x in c)}")
print('--- 0x1b030 ---'); dump(0x1b030,0x140)
print('--- 0x10b88 ---'); dump(0x10b88,0x80)
print('--- 0x10f28 ---'); dump(0x10f28,0x80)
print('--- 0x2080 ---'); dump(0x2080,0x80)
