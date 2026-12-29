from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
o=0x19160
names=[]; zeros=0
while o < len(b)-8 and len(names)<500:
    n=struct.unpack_from("<I",b,o)[0]
    if n==0:
        o+=4; zeros+=1
        if zeros>16: break
        continue
    if n>256 or (n*2+o+4)>len(b): break
    raw=b[o+4:o+4+n*2]
    try: s=raw.decode("utf-16-le")
    except: break
    if not all(32<=ord(c)<127 for c in s): break
    names.append((o,s)); zeros=0
    o=(o+4+n*2+7)//8*8
print("count",len(names),"first",names[0][1],"last",names[-1][1],"end",hex(o))
for i,(off,s) in enumerate(names):
    if i<8 or i>len(names)-8: print(hex(off), s)
print("bytes after end:")
for off in range(o, min(len(b),o+160), 16):
    c=b[off:off+16]
    print(hex(off), c.hex(" "), "".join(chr(x) if 32<=x<127 else "." for x in c))
