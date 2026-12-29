from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
o=0x19160
names=[]
while o < len(b)-8:
    n=struct.unpack_from("<I",b,o)[0]
    if n==0 or n>256: break
    raw=b[o+4:o+4+n*2]
    try: s=raw.decode("utf-16-le")
    except: break
    if not all(32<=ord(c)<127 for c in s): break
    names.append((o,s))
    o=(o+4+n*2+7)//8*8
print("count",len(names),"start",hex(names[0][0]),"end",hex(o))
print("first",names[:10])
print("last",names[-10:])
print("next 128 bytes:")
for off in range(o, o+128, 16):
    c=b[off:off+16]; print(hex(off), c.hex(" "))

