#!/usr/bin/env python3
"""方法字节量法（统一口径）：帧表相邻差 + ret 扫订正。

用法:
  python tools/mbytes.py <exe> [Class.method|ClassName]
说明:
  - 帧表相邻差 = sorted(best) 里「下一个方法起点 − 本方法起点」
  - ret 扫订正 = 方法内第一个 ret(+1) − 起点；帧表有伪起点时会截短/膨胀，取二者较可信者
  - 单给类名时打印该类全部方法
"""
import sys, bisect, struct
sys.path.insert(0, '/home/user/src/tools')
from instrpat import load
from capstone import Cs, CS_ARCH_X86, CS_MODE_64


def build(exe):
    buf, secs, ranges, starts, best = load(exe)
    items = sorted(((va, fr) for va, fr in best.values()), key=lambda x: x[0])
    return items


def ret_end(buf, secs, va, limit, code_buf):
    md = Cs(CS_ARCH_X86, CS_MODE_64)
    off = code_buf[0] + (va - code_buf[1])
    raw = buf[off:off + limit]
    for ins in md.disasm(raw, va):
        if ins.mnemonic in ('ret', 'retq'):
            return ins.address + ins.size - va
        if ins.mnemonic == 'int3':
            return ins.address - va
    return None


def span_end(va, limit, code_buf):
    """最后一个非填充指令的结束地址 − 起点（跨早返回、跨多个 ret，最稳）"""
    md = Cs(CS_ARCH_X86, CS_MODE_64)
    off = code_buf[0] + (va - code_buf[1])
    raw = code_buf[2][off:off + limit]
    ins = list(md.disasm(raw, va))
    end = 0
    for x in ins:
        if x.mnemonic in ('int3', 'nop', 'hlt', 'ud2'):
            continue
        end = x.address + x.size
    return (end - va) if end else None


def main():
    exe = sys.argv[1]
    want = sys.argv[2] if len(sys.argv) > 2 else ''
    buf = open(exe, 'rb').read()
    items = build(exe)
    buf2, secs, ranges, starts, best = load(exe)
    tr = [x for x in secs if x[0] == '.text'][0]
    code_buf = (tr[3], tr[1], buf)
    rows = []
    for i, (va, fr) in enumerate(items):
        cn, fn, full, f, line = fr
        nxt = items[i + 1][0] if i + 1 < len(items) else va + 64
        gap = nxt - va
        rb = ret_end(buf, secs, va, min(gap + 64, 20000), code_buf)
        sp = span_end(va, min(gap, 20000), code_buf)
        rows.append((cn, fn, va, gap, rb, sp))
    sel = [r for r in rows if (want in r[0] or want == r[1] or want in (r[0] + '.' + r[1]))] if want else rows
    for cn, fn, va, gap, rb, sp in sel:
        print('%-28s %-26s %#010x gap=%6d span=%s ret=%s' % (cn, fn, va, gap, sp, rb))


if __name__ == '__main__':
    main()
