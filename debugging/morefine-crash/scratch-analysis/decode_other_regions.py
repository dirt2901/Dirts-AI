from pathlib import Path
import struct, re
exec(open('scratch/parse_regions.py').read().split('for p in [Path')[0])
for fn,idx in [("122226-43125-01.dmp",9),("122026-40578-01.dmp",8)]:
    p=Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps")/fn
    b=p.read_bytes(); mods=load(b); t=find_table(b)
    if not t: print(fn,"no table"); continue
    off,cnt=t
    addr,foff,ln=struct.unpack_from("<QII",b,off+idx*16)
    print("="*90); print(fn,"region",idx,"addr",hex(addr),"len",hex(ln))
    for o in range(foff, foff+ln, 8):
        v=struct.unpack_from("<Q",b,o)[0]; m=mf(v,mods)
        if m and m[0] not in ('ntoskrnl.exe',):
            print(f"  +0x{o-foff:03x}: 0x{v:016x} {m[0]}+0x{m[1]:x}")
