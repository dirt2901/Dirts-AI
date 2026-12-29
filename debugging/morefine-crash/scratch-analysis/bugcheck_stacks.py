from pathlib import Path
import struct, re

def load_modules(b, e0):
    mods=[]
    for i in range(400):
        off=e0+i*0x90
        if off+0x50>len(b): break
        nr=struct.unpack_from("<Q",b,off)[0]
        if nr<=0 or nr>=len(b): break
        try:
            n=struct.unpack_from("<I",b,nr)[0]
            if n==0 or n>256: break
            name=b[nr+4:nr+4+n*2].decode("utf-16-le")
            if not all(32<=ord(c)<127 for c in name): break
        except Exception: break
        base=struct.unpack_from("<Q",b,off+0x38)[0]
        size=struct.unpack_from("<Q",b,off+0x48)[0]
        mods.append((base,size,name))
        # detect end: next entry name pointer check will handle
    return mods

for p in sorted(Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps").glob("*.dmp")):
    b=p.read_bytes()
    i=b.find("ntoskrnl.exe".encode("utf-16-le")); nr0=i-4
    ptr=struct.pack("<Q", nr0)
    e0=None
    for m in re.finditer(re.escape(ptr), b):
        c=m.start()
        try:
            nr=struct.unpack_from("<Q",b,c+0x90)[0]; n=struct.unpack_from("<I",b,nr)[0]
            if b[nr+4:nr+4+n*2].decode("utf-16-le")=="hal.dll": e0=c; break
        except: pass
    mods=load_modules(b,e0)
    mods=[m for m in mods if m[0] and m[1]]
    mods.sort()
    def modfor(a):
        for base,size,name in mods:
            if base<=a<base+size: return name,a-base
            if base>a: break
        return None
    print("="*80); print(p.name, "modules", len(mods), "e0", hex(e0))
    pat=struct.pack("<Q",0x133); seq=None
    for m in re.finditer(re.escape(pat), b):
        if struct.pack("<Q",0x500) in b[m.start():m.start()+48]: seq=m.start(); break
    print("bugcheck seq file offset", hex(seq))
    # print nearby qwords from seq-0x80 to seq+0x300 with module mapping for non-nt
    for o in range((seq-0x100)&~7, seq+0x300, 8):
        v=struct.unpack_from("<Q",b,o)[0]
        mm=modfor(v)
        if mm and mm[0]!="ntoskrnl.exe":
            print(f"  {o:06x} rel {o-seq:+05x}: 0x{v:016x} {mm[0]}+0x{mm[1]:x}")
    # stack chunk likely within same 4KB file-ish region; scan seq-0x200..seq+0x800 for non-nt pointers
    hits=[]
    for o in range(max(0,seq-0x400), min(len(b)-8, seq+0x800)):
        v=struct.unpack_from("<Q",b,o)[0]
        mm=modfor(v)
        if mm and mm[0]!="ntoskrnl.exe" and (o%8==(seq%8)):
            hits.append((o-seq, v, mm))
    print("aligned non-nt hits around seq:", [(hex(a), m[0]+"+0x%x"%m[1]) for a,v,m in hits])
