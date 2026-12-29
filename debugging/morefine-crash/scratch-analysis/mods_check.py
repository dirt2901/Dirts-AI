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
    mods.append((base,size,name,i))
mods.sort()
prev_end=0
overlaps=0
for base,size,name,i in mods:
    if base < prev_end:
        overlaps+=1
        print("OVERLAP", name, hex(base), hex(size), 'prev_end', hex(prev_end))
    prev_end=max(prev_end, base+size)
print("total mods",len(mods),"overlaps",overlaps)
for base,size,name,i in mods:
    if 0xfffff80178c00000 <= base <= 0xfffff80179000000 or 0xfffff80179400000 <= base <= 0xfffff80179a00000:
        print(f"{i:3d} 0x{base:016x}-0x{base+size:016x} size=0x{size:x} {name}")
# inspect specific pointers in big groups
for off in [0x2316fe, 0x232000, 0x24f000, 0x252700, 0x272000]:
    print(hex(off), [hex(struct.unpack_from('<Q',b,off+k)[0]) for k in range(0,16,8)])
