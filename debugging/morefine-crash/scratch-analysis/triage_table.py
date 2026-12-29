from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
base=0x1b030; n=0x32
for i in range(n):
    off=base+i*16
    addr, foff, ln = struct.unpack_from("<QII", b, off)
    sample=b[foff:foff+min(16,ln)]
    print(f"{i:2d} addr=0x{addr:016x} file=0x{foff:06x} len=0x{ln:x} sample={sample.hex()}")
