from pathlib import Path
import struct
exec(open('scratch/parse_regions.py').read().split('for p in [Path')[0])
for fn in ["122026-40578-01.dmp","122226-43125-01.dmp","122426-47312-01.dmp"]:
    p=Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps")/fn
    b=p.read_bytes(); mods=load(b); t=find_table(b)
    print("="*90); print(fn, "table", t[:2] if t else None)
    if not t: continue
    off,cnt=t
    for k in range(cnt):
        addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
        if ln==0x300:
            for r in range(0,ln,0x18):
                ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r)
                if t1==0 or t2==0 or t2<t1:
                    m=mf(ptr,mods)
                    print(f"  region {k} rec {r//0x18}: ptr={m[0] if m else hex(ptr)}+0x{(m[1] if m else 0):x} t1=0x{t1:x} t2=0x{t2:x} diff={t2-t1}")
