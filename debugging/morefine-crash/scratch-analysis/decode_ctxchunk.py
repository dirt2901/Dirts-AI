from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
mods=[]
for i in range(212):
    off=0x11a20+i*0x90
    nr=struct.unpack_from("<Q",b,off)[0]
    n=struct.unpack_from("<I",b,nr)[0]
    name=b[nr+4:nr+4+n*2].decode("utf-16-le")
    base=struct.unpack_from("<Q",b,off+0x38)[0]
    size=struct.unpack_from("<Q",b,off+0x48)[0]
    if base and size: mods.append((base,size,name))
mods.sort()
def modfor(addr):
    for base,size,name in mods:
        if base<=addr<base+size: return name, addr-base
        if base>addr: break
    return None
start=0x2ede2; ln=0x3f8
for o in range(start,start+ln,8):
    v=struct.unpack_from("<Q",b,o)[0]
    m=modfor(v)
    tag = f"{m[0]}+0x{m[1]:x}" if m else ""
    if v or m:
        print(f"0x2edc08+0x{(o-start)+0x1da:03x} [file {o:06x}] 0x{v:016x} {tag}")
