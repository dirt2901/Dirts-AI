from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
names_off=0x19160
def getname(rva):
    n=struct.unpack_from("<I",b,rva)[0]; return b[rva+4:rva+4+n*2].decode("utf-16-le")
for i in range(4):
    off=0x11a20+i*0x90
    print("ENTRY",i,"at",hex(off))
    for j in range(0,0x90,8):
        v=struct.unpack_from("<Q",b,off+j)[0]
        print(f"  +{j:02x}: 0x{v:016x} ({v})")
    nr=struct.unpack_from("<Q",b,off)[0]
    print("  name@", hex(nr), getname(nr) if 0<nr<len(b) else "?")
