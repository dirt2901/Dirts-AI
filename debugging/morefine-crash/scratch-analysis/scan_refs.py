from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
for val in [0x19160, 0x19160-0x2000, 0x1aba4, 0x1aba4-0x2000]:
    pat=struct.pack("<I", val)
    idx=[]; s=0
    while True:
        i=b.find(pat,s)
        if i<0: break
        idx.append(i); s=i+1
    print(hex(val), len(idx), [hex(i) for i in idx[:10]])
# find plausible module base addresses: values in fffff801 e6000000 - e8000000 aligned 0x10000
vals={}
for o in range(0, len(b)-8, 8):
    v=struct.unpack_from("<Q",b,o)[0]
    if 0xfffff80000000000 <= v <= 0xfffff81000000000 and (v & 0xffff)==0:
        vals.setdefault(v,[]).append(o)
print("aligned fffff800.. values:", len(vals))
for v,offs in sorted(vals.items(), key=lambda kv: -len(kv[1]))[:30]:
    print(hex(v), len(offs), [hex(x) for x in offs[:5]])
