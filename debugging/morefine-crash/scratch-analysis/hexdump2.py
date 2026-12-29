from pathlib import Path
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
def dump(off,n):
    for o in range(off,off+n,16):
        c=b[o:o+16]
        print(f"{o:06x}  {c.hex(' '):<47}  {''.join(chr(x) if 32<=x<127 else '.' for x in c)}")
print('--- 0x1ff0 ---'); dump(0x1ff0,0x120)
print('--- 0x11980 ---'); dump(0x11980,0x160)
