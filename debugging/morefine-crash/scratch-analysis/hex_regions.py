from pathlib import Path
b=Path("morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
for foff in (0x3dc7a,0x3d67a,0x3c47a,0x3c17a):
    print("---",hex(foff))
    for o in range(foff, foff+0x80, 16):
        c=b[o:o+16]; print(f"  {o:06x} {c.hex(' ')}")
