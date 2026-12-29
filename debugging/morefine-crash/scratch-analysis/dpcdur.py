from pathlib import Path
import struct, re
# re-use parse_regions approach quickly
exec(open('scratch/parse_regions.py').read().split('for p in [Path')[0])
for p in [Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp"), Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122226-43125-01.dmp")]:
    b=p.read_bytes(); mods=load(b); off,cnt=find_table(b)
    print("="*90); print(p.name)
    allrecs=[]
    for k in range(cnt):
        addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
        if ln==0x300:
            for r in range(0,ln,0x18):
                ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r)
                m=mf(ptr,mods)
                if m: allrecs.append((t2-t1 if t2>=t1 else -1, k, r//0x18, m[0], m[1], t1, t2))
        # also region 9/8 style longer stacks? skip
    allrecs.sort(reverse=True)
    print("top 15 longest DPC records (dt, region, rec, module, off, t1, t2):")
    for rec in allrecs[:15]:
        dt,k,r,name,off,t1,t2=rec
        print(f"  dt={dt:>10} region={k:2d} rec={r:2d} {name}+0x{off:x} t1=0x{t1:x} t2=0x{t2:x}")
    # per-region max dt and module
    print("per-region max:")
    for k in range(cnt):
        addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
        if ln==0x300:
            best=None
            for r in range(0,ln,0x18):
                ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r); m=mf(ptr,mods)
                dt=t2-t1 if t2>=t1 else -1
                if m and (best is None or dt>best[0]): best=(dt,m[0],m[1],r//0x18,t1,t2,addr)
            if best: print(f"  region {k:2d} addr=0x{addr:x}: max dt={best[0]} {best[1]}+0x{best[2]:x} rec{best[3]} t1=0x{best[4]:x} t2=0x{best[5]:x}")
