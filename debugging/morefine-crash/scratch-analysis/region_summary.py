from pathlib import Path
import struct, re
exec(open('scratch/parse_regions.py').read().split('for p in [Path')[0])
p=Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp")
b=p.read_bytes(); mods=load(b); off,cnt=find_table(b)
maxT=0; info={}
for k in range(cnt):
    addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
    if ln==0x300:
        recs=[]
        for r in range(0,ln,0x18):
            ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r); m=mf(ptr,mods)
            recs.append((t2, t2-t1, m[0] if m else '?', m[1] if m else 0, r//0x18))
            if t2>maxT: maxT=t2
        info[k]=(addr,recs)
print("max t2", hex(maxT))
for k in sorted(info):
    addr,recs=info[k]
    recs_sorted=sorted(recs, reverse=True)
    latest=recs_sorted[0]
    from collections import Counter
    c=Counter(x[2] for x in recs)
    long=recs_sorted[0]
    longest=max(recs, key=lambda x:x[1])
    print(f"region {k:2d} addr=0x{addr:x} latest_t2={hex(latest[0])} (max-{maxT-latest[0]:,}) rec{latest[4]} {latest[2]}+0x{latest[3]:x} | longest dt={longest[1]:,} {longest[2]}+0x{longest[3]:x} | mods={dict(c)}")
