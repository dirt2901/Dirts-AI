from pathlib import Path
import struct, re

def load(b):
    i=b.find("ntoskrnl.exe".encode("utf-16-le")); nr0=i-4; ptr=struct.pack("<Q",nr0); e0=None
    for m in re.finditer(re.escape(ptr),b):
        c=m.start()
        try:
            nr=struct.unpack_from("<Q",b,c+0x90)[0]; n=struct.unpack_from("<I",b,nr)[0]
            if b[nr+4:nr+4+n*2].decode("utf-16-le")=="hal.dll": e0=c; break
        except: pass
    mods=[]
    for k in range(400):
        off=e0+k*0x90
        try:
            nr=struct.unpack_from("<Q",b,off)[0]
            if nr<=0 or nr>=len(b): break
            n=struct.unpack_from("<I",b,nr)[0]
            if n==0 or n>256: break
            name=b[nr+4:nr+4+n*2].decode("utf-16-le")
            if not all(32<=ord(c)<127 for c in name): break
        except: break
        base=struct.unpack_from("<Q",b,off+0x38)[0]; size=struct.unpack_from("<Q",b,off+0x48)[0]
        if base and size: mods.append((base,size,name))
    mods.sort(); return mods

def mf(a,mods):
    for base,size,name in mods:
        if base<=a<base+size: return name,a-base
        if base>a: break
    return None

def find_table(b):
    n=len(b)
    for hdr in range(0, min(0x4000,n-8), 4):
        off,cnt=struct.unpack_from("<II",b,hdr)
        if not (10<=cnt<=200 and 0x1000<=off<n-16*cnt): continue
        ok=0
        for k in range(cnt):
            addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
            if addr>=0xffff800000000000 and 0<=foff<n and 0<ln<=0x200000 and foff+ln<=n: ok+=1
        if ok==cnt: return off,cnt
    return None

for p in [Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122226-43125-01.dmp"), Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp")]:
    b=p.read_bytes(); mods=load(b); off,cnt=find_table(b)
    print("="*100); print(p.name, "table entries",cnt)
    for k in range(cnt):
        addr,foff,ln=struct.unpack_from("<QII",b,off+k*16)
        if ln==0x300:
            print(f"-- region {k} addr=0x{addr:x} file=0x{foff:x}")
            # records 0x18 each
            for r in range(0,ln,0x18):
                ptr,t1,t2=struct.unpack_from("<QQQ",b,foff+r)
                m=mf(ptr,mods)
                tag=f"{m[0]}+0x{m[1]:x}" if m else f"nonmod 0x{ptr:x}"
                print(f"   rec{r//0x18:2d}: {tag:30s} t1=0x{t1:x} t2=0x{t2:x} dt={t2-t1 if t2>=t1 else '-'}")
