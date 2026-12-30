#!/usr/bin/env python3
"""全库重画像（CHECK_POINTER 已开的 run7 口径）：类级/方法级 gap 拆分。

用法: python tools/reprofile.py <ours.exe> <official.exe> [out.json]

口径：同名多帧按地址序编号（类, 方法, 序号），不用 (类,方法) 折叠，避免把闭包重复帧的字节算丢。
"""
import sys, json, collections, bisect
sys.path.insert(0, '/home/user/src/tools')
from instrpat import load
from capstone import *; from capstone.x86 import *

HELP_MIN = 0.25


def callsets(exe):
    buf, secs, ranges, starts, best = load(exe)
    md = Cs(CS_ARCH_X86, CS_MODE_64); md.detail = True
    tr = [x for x in secs if x[0] == '.text'][0]
    out = {}; hist = collections.Counter(); ordn = collections.Counter()
    for fn in sorted(best):
        va, fr = best[fn]
        i = bisect.bisect_left(starts, fn); s, e = ranges[i]
        cs = set()
        for x in md.disasm(buf[tr[3] + (s - tr[1]):tr[3] + (e - tr[1])], s):
            if x.mnemonic == 'call' and x.operands and x.operands[0].type == X86_OP_IMM:
                cs.add(x.operands[0].imm)
        k0 = (fr[0], fr[1]); idx = ordn[k0]; ordn[k0] += 1
        out[(fr[0], fr[1], idx)] = (e - s, cs)
        for t in cs: hist[t] += 1
    n = max(len(out), 1)
    helpers = {t for t, c in hist.items() if c > HELP_MIN * n}
    return out, helpers


def is_stub(v, helpers):
    size, cs = v
    return not (cs - helpers)


def off_real(v, helpers):
    size, cs = v
    return bool(cs - helpers) or size > 1200


def main():
    ours_exe, off_exe = sys.argv[1], sys.argv[2]
    out_path = sys.argv[3] if len(sys.argv) > 3 else '/tmp/reest7.json'
    mo, mh = callsets(ours_exe)
    oo, oh = callsets(off_exe)

    cls_o = collections.defaultdict(lambda: {'n': 0, 'b': 0})
    cls_m = collections.defaultdict(lambda: {'n': 0, 'b': 0})
    cls_miss = collections.defaultdict(list)
    cls_extra = collections.defaultdict(list)
    cls_stub = collections.defaultdict(lambda: {'n': 0, 'b': 0, 'meth': []})

    for k, (size, cs) in oo.items():
        cls_o[k[0]]['n'] += 1; cls_o[k[0]]['b'] += size
    for k, (size, cs) in mo.items():
        cls_m[k[0]]['n'] += 1; cls_m[k[0]]['b'] += size
        if is_stub((size, cs), mh) and k in oo and off_real(oo[k], oh):
            cls_stub[k[0]]['n'] += 1; cls_stub[k[0]]['b'] += oo[k][0]; cls_stub[k[0]]['meth'].append(k[1])
    for k in oo:
        if k not in mo:
            cls_miss[k[0]].append(k[1] + ('' if k[2] == 0 else '#%d' % k[2]))
    for k in mo:
        if k not in oo:
            cls_extra[k[0]].append(k[1] + ('' if k[2] == 0 else '#%d' % k[2]))

    rows = []
    for c in sorted(set(cls_o) | set(cls_m)):
        bo = cls_o.get(c, {'b': 0})['b']; bm = cls_m.get(c, {'b': 0})['b']
        rows.append({'cls': c, 'bo': bo, 'bm': bm, 'gap': bo - bm,
                     'no': cls_o.get(c, {'n': 0})['n'], 'nm': cls_m.get(c, {'n': 0})['n'],
                     'miss': cls_miss.get(c, []), 'extra': cls_extra.get(c, []),
                     'stubn': cls_stub.get(c, {'n': 0})['n'], 'stubb': cls_stub.get(c, {'b': 0})['b'],
                     'stubmeth': cls_stub.get(c, {'meth': []})['meth']})

    common = [r for r in rows if r['bo'] and r['bm']]
    only_o = [r for r in rows if r['bo'] and not r['bm']]
    only_m = [r for r in rows if r['bm'] and not r['bo']]
    sg = sum(r['gap'] for r in common)
    print('共有类 %d: 官方 %d / 我方 %d / gap %+d' % (len(common), sum(r['bo'] for r in common), sum(r['bm'] for r in common), sg))
    print('官方独有 %d 类 %d B；我方独有 %d 类 %d B' % (len(only_o), sum(r['bo'] for r in only_o), len(only_m), sum(r['bm'] for r in only_m)))

    stub_only = [r for r in common if r['stubn'] and not r['miss']]
    miss_cls = [r for r in common if r['miss']]
    ok_cls = [r for r in common if not r['stubn'] and not r['miss'] and abs(r['gap']) <= max(64, 0.02 * r['bo'])]
    resid = [r for r in common if not r['stubn'] and not r['miss'] and abs(r['gap']) > max(64, 0.02 * r['bo'])]
    for name, sel in [('空桩类', stub_only), ('缺方法类', miss_cls), ('已对齐(±2%)', ok_cls), ('方法齐但差', resid)]:
        print('%-14s %4d 类 直差 %+9d 空桩字节 %9d' % (name, len(sel), sum(r['gap'] for r in sel), sum(r['stubb'] for r in sel)))

    print('\n空桩类 top15（空桩字节/类）:')
    for r in sorted(stub_only, key=lambda x: -x['stubb'])[:15]:
        print('   %7d B  %3d 法  %-44s 直差 %+8d' % (r['stubb'], r['stubn'], r['cls'][:44], r['gap']))
    print('\n方法齐但差 top20:')
    for r in sorted(resid, key=lambda x: -x['gap'])[:20]:
        print('   %+8d  %-44s 官方 %7d / 我方 %7d' % (r['gap'], r['cls'][:44], r['bo'], r['bm']))
    print('\n缺方法类 top12:')
    for r in sorted(miss_cls, key=lambda x: -len(x['miss']))[:12]:
        print('   %3d 缺  %+8d  %-40s 缺: %s' % (len(r['miss']), r['gap'], r['cls'][:40], ','.join(r['miss'][:6])))

    json.dump({'rows': rows, 'sum_gap': sg,
               'only_o': sum(r['bo'] for r in only_o), 'only_m': sum(r['bm'] for r in only_m)},
              open(out_path, 'w'), ensure_ascii=False)
    print('\nJSON →', out_path)


main()
