#!/usr/bin/env python3
"""差分空桩识别：我方 body 只剩"栈帧记账+返回 null"(无任何真实 callee) 且官方同方法有实质逻辑。
尺寸不可靠（266/268/283…都有），指纹也不行（CFFI 透传方法也是 call 后返回 null），只有**差分**可靠。
用法: python tools/stubdiff.py <ours.exe> <official.exe>
"""
import sys, bisect, collections
sys.path.insert(0, '/home/user/src/tools')
from instrpat import load
from capstone import *; from capstone.x86 import *

HELP_MIN = 0.25   # 出现在 >25% 函数里的 call 目标 = 运行时辅助（realloc/取栈帧）

def callsets(exe):
    buf, secs, ranges, starts, best = load(exe)
    md = Cs(CS_ARCH_X86, CS_MODE_64); md.detail = True
    tr = [x for x in secs if x[0] == '.text'][0]
    out = {}; hist = collections.Counter()
    for fn, (va, fr) in best.items():
        i = bisect.bisect_left(starts, fn); s, e = ranges[i]
        ins = list(md.disasm(buf[tr[3] + (s - tr[1]):tr[3] + (e - tr[1])], s))
        cs = set()
        for x in ins:
            if x.mnemonic == 'call' and x.operands and x.operands[0].type == X86_OP_IMM:
                cs.add(x.operands[0].imm)
        out[(fr[0], fr[1])] = (e - s, cs)
        for t in cs: hist[t] += 1
    n = max(len(out), 1)
    helpers = {t for t, c in hist.items() if c > HELP_MIN * n}
    return out, helpers

mo, mh = callsets(sys.argv[1])
oo, oh = callsets(sys.argv[2])
print('我方辅助调用目标 %d 个，官方 %d 个' % (len(mh), len(oh)))
def ours_stub(v):   # 我方：无真实 callee
    size, cs = v
    return not (cs - mh)
def off_real(v):    # 官方：有真实 callee 或大体量
    size, cs = v
    return bool(cs - oh) or size > 1200
gap = []
for k, mv in mo.items():
    if k in oo and ours_stub(mv) and off_real(oo[k]):
        gap.append((oo[k][0], k[0], k[1], mv[0]))
gap.sort(reverse=True)
print('差分空桩：我方 boilerplate-only 且官方有实质逻辑 = %d 个方法，官方 body 合计 %d B' % (len(gap), sum(g[0] for g in gap)))
cls = collections.Counter(); clsb = collections.Counter()
for b, c, m, ms in gap:
    cls[c] += 1; clsb[c] += b
print('\n按类 top20（官方 body / 方法数）:')
for c, b in clsb.most_common(20):
    print('   %-48s %7d B  %d 方法' % (c, b, cls[c]))
