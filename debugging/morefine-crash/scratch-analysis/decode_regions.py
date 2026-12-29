from pathlib import Path
import struct, re
p=Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp")
b=p.read_bytes()
# modules from known entry0 0x11a20
mods=[]
for k in range(212):
    off=0x11a20+k*0x90
    nr=struct.unpack_from("<Q",b,off)[0]; n=struct.unpack_from("<I",b,nr)[0]; name=b[nr+4:nr+4+n*2].decode("utf-16-le")
    base=struct.unpack_from("<Q",b,off+0x38)[0]; size=struct.unpack_from("<Q",b,off+0x48)[0]
    if base: mods.append((base,size,name))
mods.sort()
def mf(a):
    for base,size,name in mods:
        if base<=a<base+size: return name,a-base
        if base>a: break
    return None
for idx,(foff,ln,label) in enumerate([(0x3dc7a,0x300,"region49 amdkmdag"),(0x3c47a,0x300,"region41 stornvme/storport"),(0x3d67a,0x300,"region47 storport")]):
    print("="*90); print(label, hex(foff))
    for o in range(foff, foff+ln, 8):
        v=struct.unpack_from("<Q",b,o)[0]
        m=mf(v)
        if m or (0xfffff80000000000<=v<=0xffffffffffffffff):
            tag=f"{m[0]}+0x{m[1]:x}" if m else "non-module"
            print(f"  +0x{o-foff:03x}: 0x{v:016x} {tag}")
