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
    if base and size:
        mods.append((base,size,name))
mods.sort()
def modfor(addr):
    for base,size,name in mods:
        if base<=addr<base+size: return name, addr-base
        if base>addr: break
    return None
# scan 8-aligned relative to section starts? just every byte offset step 1 to catch misalignment
hits=[]
for o in range(0, len(b)-8):
    v=struct.unpack_from("<Q",b,o)[0]
    if 0xffffc00000000000 <= v <= 0xffffffffffffffff:
        m=modfor(v)
        if m and m[0] not in ('ntoskrnl.exe',):
            hits.append((o,v,m[0],m[1]))
print('non-nt kernel-ptr hits (byte-scan):',len(hits))
from collections import Counter
print(Counter(h[2] for h in hits).most_common(40))
# group by proximity file offset (within 64 bytes)
groups=[]
for h in hits:
    if groups and h[0]-groups[-1][-1][0] < 256:
        groups[-1].append(h)
    else:
        groups.append([h])
print('groups',len(groups))
for g in groups:
    mods_in=[]
    for h in g:
        if h[2] not in mods_in: mods_in.append(h[2])
    print(f"range {g[0][0]:06x}-{g[-1][0]:06x} n={len(g)} mods={mods_in[:10]}")
