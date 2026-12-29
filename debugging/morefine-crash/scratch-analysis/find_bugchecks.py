from pathlib import Path
import struct, re
files = sorted(Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps").glob("*.dmp"))
for p in files:
    b=p.read_bytes()
    print("="*90); print(p.name, len(b))
    # find bugcheck 0x133 pattern: 33 01 00 00 00 00 00 00 ... 00 05 .. twice
    pat=struct.pack("<Q",0x133)
    for m in re.finditer(re.escape(pat), b):
        o=m.start()
        win=b[o:o+48]
        if struct.pack("<Q",0x500) in win:
            print("bugcheck seq at", hex(o), win.hex(" "))
            break
    # module names string offset
    u="ntoskrnl.exe".encode("utf-16-le")
    i=b.find(u)
    print("ntoskrnl string at", hex(i) if i>=0 else i)
    # find entries start: qword equal (i-4) appears in entry[0]; scan for it
    ptr=struct.pack("<Q", i-4)
    cands=[m.start() for m in re.finditer(re.escape(ptr), b)]
    good=[]
    for c in cands:
        # check entry1 at c+0x90 points to a valid string
        try:
            nr=struct.unpack_from("<Q",b,c+0x90)[0]
            n=struct.unpack_from("<I",b,nr)[0]
            s=b[nr+4:nr+4+min(n*2,40)].decode("utf-16-le")
            if s=="hal.dll": good.append(c)
        except Exception: pass
    print("entry0 candidates:", [hex(x) for x in cands], "valid hal:", [hex(x) for x in good])
