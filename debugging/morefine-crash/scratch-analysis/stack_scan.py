from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
# modules
mods=[]
for i in range(212):
    off=0x11a20+i*0x90
    nr=struct.unpack_from("<Q",b,off)[0]
    n=struct.unpack_from("<I",b,nr)[0]
    name=b[nr+4:nr+4+n*2].decode("utf-16-le")
    base=struct.unpack_from("<Q",b,off+0x38)[0]
    size=struct.unpack_from("<Q",b,off+0x48)[0]
    mods.append((base,size,name))
def modfor(addr):
    for base,size,name in mods:
        if base<=addr<base+size:
            return name, addr-base
    return None
# show context-ish data
print("--- 0x2ede2 region first 0x100 ---")
for o in range(0x2ede2,0x2ede2+0x100,16):
    c=b[o:o+16]; print(f"{o:06x} {c.hex(' '):<47} {''.join(chr(x) if 32<=x<127 else '.' for x in c)}")
print("--- qwords near 0x2ede2 that look like kernel pointers/values ---")
for o in range(0x2ede2,0x2ede2+0x3f8,8):
    v=struct.unpack_from("<Q",b,o)[0]
    m=modfor(v)
    if m or (0xfffff80000000000<=v<=0xffffffffffffffff):
        print(f"{o:06x} +0x{o-0x2ede2:03x}: 0x{v:016x} {m if m else ''}")
print("--- stack at 0x2f1da len 0xcf00: module pointer hits ---")
st_off=0x2f1da; st_len=0xcf00
hits=[]
for o in range(st_off, st_off+st_len-7, 8):
    v=struct.unpack_from("<Q",b,o)[0]
    m=modfor(v)
    if m:
        hits.append((o, v, m[0], m[1]))
print("hits",len(hits))
for o,v,name,d in hits:
    print(f"{o:06x} 0x{v:016x} {name}+0x{d:x}")
