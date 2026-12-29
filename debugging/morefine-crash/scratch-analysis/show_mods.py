from pathlib import Path
import struct
b=Path(r"morefine-crash-report/received-2026-12-24/Morefine-minidumps/122426-47312-01.dmp").read_bytes()
for i in range(212):
    off=0x11a20+i*0x90
    nr=struct.unpack_from("<Q",b,off)[0]
    n=struct.unpack_from("<I",b,nr)[0]
    name=b[nr+4:nr+4+n*2].decode("utf-16-le")
    base=struct.unpack_from("<Q",b,off+0x38)[0]
    ep=struct.unpack_from("<Q",b,off+0x40)[0]
    size=struct.unpack_from("<Q",b,off+0x48)[0]
    if any(k in name.lower() for k in ['stornvme','storport','amdkmdag','dxgkrnl','disk.sys','ntoskrnl','hal.dll','classpnp','volume_tracker','fvevol','wdf01000','acpi.sys','ndis.sys','tcpip.sys','amdfendr','amdgpio','amdppm']):
        print(f"{i:3d} {name:28s} base=0x{base:016x} ep=0x{ep:016x} size=0x{size:x} ({size})")
