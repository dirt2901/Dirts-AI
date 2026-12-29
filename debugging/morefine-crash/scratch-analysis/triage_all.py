from pathlib import Path
import struct, re

def load_modules(b):
    i=b.find("ntoskrnl.exe".encode("utf-16-le")); nr0=i-4
    ptr=struct.pack("<Q", nr0); e0=None
    for m in re.finditer(re.escape(ptr), b):
        c=m.start()
        try:
            nr=struct.unpack_from("<Q",b,c+0x90)[0]; n=struct.unpack_from("<I",b,nr)[0]
            if b[nr+4:nr+4+n*2].decode("utf-16-le")=="hal.dll": e0=c; break
        except: pass
    mods=[]
    for k in range(400):
        off=e0+k*0x90
        nr=struct.unpack_from("<Q",b,off)[0]
        if nr<=0 or nr>=len(b): break
        try:
            n=struct.unpack_from("<I",b,nr)[0]
            if n==0 or n>256: break
            name=b[nr+4:nr+4+n*2].decode("utf-16-le")
            if not all(32<=ord(c)<127 for c in name): break
        except: break
        base=struct.unpack_from("<Q",b,off+0x38)[0]; size=struct.unpack_from("<Q",b,off+0x48)[0]
        if base and size: mods.append((base,size,name))
    mods.sort(); return mods

def find_triage_table(b):
    # look in first 0x4000 bytes for u32 offset then u32 count
    n=len(b)
    for hdr in range(0, min(0x4000,n-8), 4):
        off,cnt=struct.unpack_from("<II",b,hdr)
        if not (10<=cnt<=200 and 0x1000<=off<n-16*cnt): continue
        ok=0
        for k in range(min(cnt,8)):
            addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
            if (addr>=0xffff800000000000) and 0<=foff<n and 0<ln<=0x200000 and foff+ln<=n: ok+=1
        if ok>=min(cnt,8):
            # verify all entries
            good=0; entries=[]
            for k in range(cnt):
                addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
                entries.append((addr,foff,ln))
                if (addr>=0xffff800000000000) and 0<=foff<n and 0<ln<=0x200000 and foff+ln<=n: good+=1
            if good==cnt: return off,cnt,entries
    return None

for p in sorted(Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps").glob("*.dmp")):
    b=p.read_bytes(); mods=load_modules(b)
    def modfor(a):
        for base,size,name in mods:
            if base<=a<base+size: return name,a-base
            if base>a: break
        return None
    print("="*90); print(p.name, "mods",len(mods))
    t=find_triage_table(b)
    if not t: print("no triage table found"); continue
    off,cnt,entries=t
    print("triage table at",hex(off),"count",cnt)
    for k,(addr,foff,ln) in enumerate(entries):
        if ln>=0x100 and ln<0x200000:
            # module hits inside region
            counts={}
            hits=[]
            for o in range(foff, foff+ln-7):
                v=struct.unpack_from("<Q",b,o)[0]
                mm=modfor(v)
                if mm:
                    counts[mm[0]]=counts.get(mm[0],0)+1
                    if mm[0] not in ('ntoskrnl.exe',): hits.append((o-foff,v,mm[0],mm[1]))
            if hits or ln>=0x300:
                top=sorted(counts.items(), key=lambda kv:-kv[1])[:8]
                print(f"  region {k:2d} addr=0x{addr:016x} file=0x{foff:06x} len=0x{ln:x} counts={top}")
                if hits:
                    # unique non-nt modules with first few offsets
                    seen=[]
                    for rel,v,name,d in hits:
                        if name not in [x[0] for x in seen]: seen.append((name, rel, d))
                    print("      non-nt first:", [(n, hex(r), hex(d)) for n,r,d in seen[:12]])
