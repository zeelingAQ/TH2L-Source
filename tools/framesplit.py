#!/usr/bin/env python3
"""把「我们 vs 官方」的帧数总差拆成三块：官方独有类、我方独有类、共有类净差。

用法: python /home/user/work/framesplit.py <ours.exe> <official.exe> [topN]
口径与 tools/framecount.py 一致（.pdata 切函数范围 + .text lea rip→StackFrame 记录，每函数取最靠前一条）。
"""
import sys, os, struct, bisect, collections
sys.path.insert(0, '/home/user/src/tools')
import framecount as fc


def frames_of(exe):
    buf = open(exe, 'rb').read()
    ib, secs = fc.sections(buf)
    ranges, starts = fc.func_ranges(buf, secs, ib)

    def func_of(va):
        i = bisect.bisect_right(starts, va) - 1
        if 0 <= i < len(ranges) and ranges[i][0] <= va < ranges[i][1]:
            return ranges[i][0]
        return None

    tn, tb, tsz, tr, trs = [x for x in secs if x[0] == '.text'][0]
    blob = buf[tr:tr + trs]
    best = {}
    i, L = 0, len(blob)
    while i < L - 7:
        if blob[i] in (0x48, 0x4c, 0x49, 0x4d) and blob[i + 1] == 0x8d and (blob[i + 2] & 0xc7) == 0x05:
            va = tb + i
            tgt = va + 7 + struct.unpack_from('<i', blob, i + 3)[0]
            fr = fc.frame_at(buf, secs, tgt)
            if fr:
                k = func_of(va)
                if k is not None and (k not in best or va < best[k][0]):
                    best[k] = (va, fr)
            i += 7
            continue
        i += 1
    return collections.Counter(v[1][0] for v in best.values())


def main():
    ours, off = sys.argv[1], sys.argv[2]
    topn = int(sys.argv[3]) if len(sys.argv) > 3 else 15
    a = frames_of(ours)   # ours
    b = frames_of(off)    # official
    print('ours frames %d classes %d | official frames %d classes %d'
          % (sum(a.values()), len(a), sum(b.values()), len(b)))
    only_off = {k: v for k, v in b.items() if k not in a}
    only_ours = {k: v for k, v in a.items() if k not in b}
    shared_pos = {k: a[k] - b[k] for k in a if k in b and a[k] > b[k]}
    shared_neg = {k: a[k] - b[k] for k in a if k in b and a[k] < b[k]}
    print('官方独有类 %d 个 / %d 帧' % (len(only_off), sum(only_off.values())))
    print('我方独有类 %d 个 / %d 帧' % (len(only_ours), sum(only_ours.values())))
    print('共有类我方多 %d 个 / +%d 帧' % (len(shared_pos), sum(shared_pos.values())))
    print('共有类我方少 %d 个 / %d 帧' % (len(shared_neg), sum(shared_neg.values())))
    net = sum(only_off.values()) - sum(only_ours.values()) - sum(shared_pos.values()) + (-sum(shared_neg.values()))
    print('净差(官方 − 我方) %d' % (sum(b.values()) - sum(a.values())))
    for title, d, rev in (('官方独有类 top', only_off, True),
                          ('我方独有类 top', only_ours, True),
                          ('我方多出来的共有类 top', shared_pos, True),
                          ('我方少的共有类 top', shared_neg, True)):
        print('--', title)
        for k, v in sorted(d.items(), key=lambda x: (x[1] if not rev else -abs(x[1])))[:topn]:
            print('   %-64s %+d' % (k, v))


if __name__ == '__main__':
    main()
