from pathlib import Path
import struct
exec(open('scratch/parse_regions.py').read().split('for p in [Path')[0])
base=Path("morefine-crash-report/received-2026-12-24/Morefine-evidence-20261224-195720/Minidumps")
for fn in ["121326-14125-01.dmp","121826-15828-01.dmp"]:
    b=(base/fn).read_bytes(); mods=load(b); t=find_table(b)
    print("="*90); print(fn, "table", t[:2] if t else None)
    if not t: continue
    off,cnt=t
    for k in range(cnt):
        addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
        if ln==0x300:
            counts={}; recs=[]
            for r in range(0,ln,0x18):
                ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r); m=mf(ptr,mods)
                nm=m[0] if m else '?'
                counts[nm]=counts.get(nm,0)+1; recs.append((t2,t2-t1,nm,r//0x18))
            recs.sort(reverse=True)
            print(f"  region {k} addr=0x{addr:x} latest={hex(recs[0][0])} latestmod={recs[0][2]} counts={counts}")
