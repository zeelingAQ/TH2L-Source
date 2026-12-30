#!/usr/bin/env python3
"""统计产物 exe 里 hxcpp StackFrame 的帧数/类数，把「帧口径」塞进 pc-report，
省掉为看一眼帧数去下 83MB 的 pc-run。

用法: python tools/framecount.py <exe> [类名,...]
    python tools/framecount.py bin/windows/bin/FreakEngine.exe Preloader
输出: 总帧数 / 类数 / 指定类的帧名列表(排序后), 打印到 stdout
"""
import sys, struct, collections, bisect

try:
    import pefile
except ImportError:
    pefile = None


def sections(buf):
    """轻量 PE 节表解析，避免强依赖 pefile"""
    e_lfanew = struct.unpack_from('<I', buf, 0x3C)[0]
    nsec = struct.unpack_from('<H', buf, e_lfanew + 6)[0]
    optsz = struct.unpack_from('<H', buf, e_lfanew + 20)[0]
    magic = struct.unpack_from('<H', buf, e_lfanew + 24)[0]
    ib = struct.unpack_from('<Q', buf, e_lfanew + 24 + 24)[0] if magic == 0x20b else struct.unpack_from('<I', buf, e_lfanew + 24 + 28)[0]
    out = []
    p = e_lfanew + 24 + optsz
    for i in range(nsec):
        name = buf[p:p + 8].rstrip(b'\0').decode('latin1')
        vsz, va, rawsz, raw = struct.unpack_from('<IIII', buf, p + 8)
        out.append((name, ib + va, max(vsz, rawsz), raw, rawsz))
        p += 40
    return ib, out


def cstr(buf, secs, va, maxn=96):
    for n, b, sz, raw, rs in secs:
        if b <= va < b + sz:
            o = raw + (va - b)
            if o < 0 or o >= len(buf):
                return None
            s = buf[o:o + maxn].split(b'\x00')[0]
            if not s or len(s) > maxn - 1:
                return None
            try:
                s = s.decode('ascii')
            except UnicodeDecodeError:
                return None
            return s if all(32 <= ord(c) < 127 for c in s) else None
    return None


def frame_at(buf, secs, va):
    for n, b, sz, raw, rs in secs:
        if b <= va < b + sz:
            o = raw + (va - b)
            if o + 40 > len(buf):
                return None
            a, c, d, e, line = struct.unpack_from('<QQQQQ', buf, o)
            if not (0 < line < 200000):
                return None
            cn, fn, full, f = (cstr(buf, secs, x) for x in (a, c, d, e))
            if not (cn and fn and full and f):
                return None
            if not f.endswith('.hx') or '.' not in full:
                return None
            if not (full.endswith('.' + fn) or full == fn):
                return None
            return (cn, fn, full, f, line)
    return None


def func_ranges(buf, secs, ib):
    pd = [x for x in secs if x[0] == '.pdata']
    if not pd:
        return [], []
    n, b, sz, raw, rs = pd[0]
    out = []
    for i in range(rs // 12):
        s0, e0, _ = struct.unpack_from('<III', buf, raw + i * 12)
        if s0 and e0 > s0:
            out.append((ib + s0, ib + e0))
    out.sort()
    return out, [r[0] for r in out]


def main():
    exe = sys.argv[1]
    want = set(sys.argv[2].split(',')) if len(sys.argv) > 2 and sys.argv[2] else set()
    buf = open(exe, 'rb').read()
    ib, secs = sections(buf)
    ranges, starts = func_ranges(buf, secs, ib)

    def func_of(va):
        i = bisect.bisect_right(starts, va) - 1
        if 0 <= i < len(ranges) and ranges[i][0] <= va < ranges[i][1]:
            return ranges[i][0]
        return None

    # 与 decomp/94_frame_funcs.py 同口径: .text 里 lea rip→记录; 每个函数只取地址最靠前的那条
    tn, tb, tsz, tr, trs = [x for x in secs if x[0] == '.text'][0]
    blob = buf[tr:tr + trs]
    best = {}
    i, L = 0, len(blob)
    while i < L - 7:
        if blob[i] in (0x48, 0x4c, 0x49, 0x4d) and blob[i + 1] == 0x8d and (blob[i + 2] & 0xc7) == 0x05:
            va = tb + i
            tgt = va + 7 + struct.unpack_from('<i', blob, i + 3)[0]
            fr = frame_at(buf, secs, tgt)
            if fr:
                fn = func_of(va)
                if fn and (fn not in best or va < best[fn][0]):
                    best[fn] = (va, fr)
            i += 7
            continue
        i += 1
    cls = collections.Counter(v[1][0] for v in best.values())
    print('frames %d  classes %d  (pdata funcs %d)' % (len(best), len(cls), len(ranges)))
    for k in sorted(want):
        got = sorted(v[1][1] for v in best.values() if v[1][0] == k)
        print('%s frames=%d %s' % (k, len(got), ','.join(got)))


if __name__ == '__main__':
    main()
