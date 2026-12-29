from pathlib import Path
import struct, re
exec(open('scratch/parse_regions.py').read().split('for p in [Path')[0])
for p in [Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp"), Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122226-43125-01.dmp"), Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122026-40578-01.dmp")]:
    b=p.read_bytes(); mods=load(b); t=find_table(b)
    print("="*100); print(p.name, "table", t)
    if not t: continue
    off,cnt=t; rows=[]
    for k in range(cnt):
        addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
        if ln==0x300:
            for r in range(0,ln,0x18):
                ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r); m=mf(ptr,mods)
                rows.append((t2,t1,k,r//0x18,m[0] if m else 'NONMOD+0x%x'%ptr, m[1] if m else 0))
    rows.sort(reverse=True)
    print("latest 25 DPC trace records by t2:")
    for t2,t1,k,r,name,off in rows[:25]:
        print(f"  t2=0x{t2:x} dt={t2-t1:>9} region={k:2d} rec={r:2d} {name}+0x{off:x}")
