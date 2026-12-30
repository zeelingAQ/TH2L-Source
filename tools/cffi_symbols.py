#!/usr/bin/env python3
"""提取 NativeCFFI.boot 家族注册的 C 符号集（lea rip → .rdata 字符串，按 lime_ 前缀过滤）。
用法: python tools/cffi_symbols.py <exe> [--diff <other_exe>]
口径固定：同一脚本跑两遍，不做任何按类/按尺寸的额外过滤（大帧、小帧都收）。
"""
import sys, bisect, re
sys.path.insert(0, '/home/user/src/tools')
from instrpat import load
from capstone import *; from capstone.x86 import *
CLS = 'lime._internal.backend.native.NativeCFFI'

def exe(p):
    buf, secs, ranges, starts, best = load(p)
    tr = secs[0]
    md = Cs(CS_ARCH_X86, CS_MODE_64); md.detail = True
    return dict(buf=buf, secs=secs, tr=tr, ranges=ranges, starts=starts, best=best, md=md)

def va2off(secs, va):
    for name, base, sz, off, vsz in secs:
        if base <= va < base + sz: return off + (va - base)
    return None

def best_str(raw):
    for sl in (raw, raw[8:]):
        m = re.match(rb'[A-Za-z_][ -~]{3,100}', sl)
        if m: return m.group().decode('ascii')
    return None

def symbols(E):
    out = []
    for k, v in E['best'].items():
        if v[1][0] != CLS or v[1][1] != 'boot': continue
        i = bisect.bisect_left(E['starts'], k); s, e = E['ranges'][i]
        tr = E['tr']
        for x in E['md'].disasm(E['buf'][tr[3]+(s-tr[1]):tr[3]+(e-tr[1])], s):
            if x.mnemonic == 'lea' and x.operands[1].type == X86_OP_MEM and x.operands[1].mem.base == X86_REG_RIP:
                tgt = x.address + x.size + x.operands[1].mem.disp
                o = va2off(E['secs'], tgt)
                if o is None: continue
                t = best_str(E['buf'][o:o+128])
                if t and t.startswith('lime_'): out.append(t)
    return set(out)

def main():
    a = exe(sys.argv[1]); sa = symbols(a)
    print('%s：lime_ 符号 %d 条' % (sys.argv[1], len(sa)))
    if '--diff' in sys.argv:
        b = exe(sys.argv[sys.argv.index('--diff')+1]); sb = symbols(b)
        print('%s：lime_ 符号 %d 条' % (sys.argv[sys.argv.index('--diff')+1], len(sb)))
        print('差：仅左 %d / 仅右 %d' % (len(sa-sb), len(sb-sa)))
        for x in sorted(sa-sb): print('   仅左 ', x)
        for x in sorted(sb-sa): print('   仅右 ', x)

if __name__ == '__main__': main()
