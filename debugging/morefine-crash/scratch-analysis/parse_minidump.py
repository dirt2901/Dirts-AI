import struct, sys, pathlib

def u32(b, o): return struct.unpack_from('<I', b, o)[0]
def u64(b, o): return struct.unpack_from('<Q', b, o)[0]
def i64(b, o): return struct.unpack_from('<q', b, o)[0]

def read_mdstring(data, rva):
    if not rva: return ''
    ln = u32(data, rva)
    raw = data[rva+4:rva+4+ln]
    return raw.decode('utf-16-le', errors='replace')

def parse(path):
    data = pathlib.Path(path).read_bytes()
    if data[:4] != b'MDMP':
        print('NOT MDMP', path); return
    ver, nstreams, dir_rva, checksum, ts, flags = struct.unpack_from('<IIIIII', data, 4) + (u64(data, 24),) if False else (None,)*6
    ver = u32(data,4); nstreams = u32(data,8); dir_rva = u32(data,12); checksum = u32(data,16); ts = u32(data,20); flags = u64(data,24)
    print('='*80)
    print('FILE', path, 'size', len(data))
    print('version %x.%x streams %d dir_rva %d timestamp %d flags %x' % (ver>>16, ver&0xffff, nstreams, dir_rva, ts, flags))
    streams = {}
    for i in range(nstreams):
        st, sz, rva = struct.unpack_from('<III', data, dir_rva + i*12)
        streams[st] = (sz, rva)
    print('streams:', {hex(k):(v[0], v[1]) for k,v in streams.items()})

    # System info
    if 7 in streams:
        sz, rva = streams[7]
        arch, level, rev, ncpu, ptype = struct.unpack_from('<HHHBB', data, rva)
        major, minor, build, plat = struct.unpack_from('<IIII', data, rva+8)
        print('SystemInfo: arch=%d (%s) ncpu=%d windows %d.%d build %d' % (arch, 'AMD64' if arch==9 else '?', ncpu, major, minor, build))

    # Modules
    modules = []
    if 4 in streams:
        sz, rva = streams[4]
        n = u32(data, rva)
        print('Modules:', n)
        for i in range(n):
            off = rva + 4 + i*108
            base = u64(data, off); size = u32(data, off+8); tds = u32(data, off+12)
            name_rva = u32(data, off+20)
            name = read_mdstring(data, name_rva)
            modules.append((base, size, name, tds))
        # print non-microsoft / interesting modules and all sorted by base
        for base, size, name, tds in modules:
            short = name.split('\\')[-1]
            print('  %016x-%016x %7d %s' % (base, base+size, size, short))

    # Unloaded modules
    if 14 in streams:
        sz, rva = streams[14]
        try:
            hdr_size, entry_size = struct.unpack_from('<II', data, rva)
            n = u32(data, rva+8)
            print('Unloaded modules:', n, 'hdr', hdr_size, 'entry', entry_size)
            for i in range(n):
                off = rva + hdr_size + i*entry_size
                base, size, cksum, tds, name_rva = struct.unpack_from('<QIIII', data, off)
                print('  %016x %7d %s' % (base, size, read_mdstring(data, name_rva).split('\\')[-1]))
        except Exception as e:
            print('  unloaded parse err', e)

    # Exception stream
    exc_thread = None; exc_ctx = None
    if 6 in streams:
        sz, rva = streams[6]
        tid = u32(data, rva)
        code = u32(data, rva+8); eflags = u32(data, rva+12); erec = u64(data, rva+16); eaddr = u64(data, rva+24); nparams = u32(data, rva+32)
        params = [u64(data, rva+40+8*k) for k in range(min(nparams, 15))]
        ctx_sz, ctx_rva = struct.unpack_from('<II', data, rva+8+152)
        print('Exception: thread=%d code=0x%08x flags=0x%x addr=0x%016x nparams=%d params=%s' % (tid, code, eflags, eaddr, nparams, [hex(p) for p in params]))
        print('  context: size %d rva %d' % (ctx_sz, ctx_rva))
        if ctx_rva and ctx_sz >= 0x100:
            exc_ctx = (u64(data, ctx_rva+0x98), u64(data, ctx_rva+0xf8), u64(data, ctx_rva+0x80), u64(data, ctx_rva+0x88), u64(data, ctx_rva+0xa0))
            print('  RSP=%016x RIP=%016x RAX=%016x RDX=%016x RBP=%016x' % exc_ctx)
        exc_thread = tid

    # Threads + stacks
    threads = {}
    if 3 in streams:
        sz, rva = streams[3]
        n = u32(data, rva)
        print('Threads:', n)
        for i in range(n):
            off = rva + 4 + i*48
            tid = u32(data, off); susp=u32(data,off+4); pc=u32(data,off+8); pr=u32(data,off+12)
            teb = u64(data, off+16)
            st_start = u64(data, off+24); st_size = u32(data, off+32); st_rva = u32(data, off+36)
            ctx_sz = u32(data, off+40); ctx_rva = u32(data, off+44)
            rsp = rip = None
            if ctx_sz >= 0x100 and ctx_rva:
                rsp = u64(data, ctx_rva+0x98); rip = u64(data, ctx_rva+0xf8)
            threads[tid] = dict(tid=tid, rsp=rsp, rip=rip, st_start=st_start, st_size=st_size, st_rva=st_rva, ctx_rva=ctx_rva, ctx_sz=ctx_sz)
            mark = ' <== EXC' if tid == exc_thread else ''
            print('  tid %5d rsp=%s rip=%s stack[%016x+%d @%d]%s' % (tid, ('%016x'%rsp) if rsp is not None else '?', ('%016x'%rip) if rip is not None else '?', st_start, st_size, st_rva, mark))
    return data, streams, modules, threads, exc_thread

def mod_for(addr, modules):
    for base, size, name, tds in modules:
        if base <= addr < base + size:
            return base, size, name.split('\\')[-1], addr - base
    return None

def scan_stack(data, threads, modules, only_tid=None):
    for tid, t in threads.items():
        if only_tid is not None and tid != only_tid: continue
        if not t['st_size'] or not t['st_rva']: continue
        st = data[t['st_rva']:t['st_rva']+t['st_size']]
        hits = []
        for o in range(0, len(st)-7, 8):
            v = struct.unpack_from('<Q', st, o)[0]
            if v == 0: continue
            m = mod_for(v, modules)
            if m:
                base, size, name, delta = m
                hits.append((t['st_start']+o, v, name, delta))
        if not hits: continue
        # summarize unique modules in stack order with counts
        seen_order = []
        for a,v,n,d in hits:
            if n not in seen_order: seen_order.append(n)
        print('  tid %d stack module hits (in stack order low->high): %s' % (tid, ', '.join(seen_order)))
        if only_tid is not None:
            for a,v,n,d in hits:
                print('    %016x -> %s+0x%x' % (a, n, d))

if __name__ == '__main__':
    for p in sys.argv[1:]:
        res = parse(p)
        if not res: continue
        data, streams, modules, threads, exc_thread = res
        if exc_thread in threads:
            t = threads[exc_thread]
            print('Exception thread stack: start=%016x size=%d rsp=%016x' % (t['st_start'], t['st_size'], t['rsp'] if t['rsp'] else 0))
            scan_stack(data, threads, modules, only_tid=exc_thread)
        print('All thread stack module-order summary:')
        scan_stack(data, threads, modules, only_tid=None)
