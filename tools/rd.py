#!/usr/bin/env python3
"""紧凑反汇编打印：把「纯取库地址/库调用」连续段折叠成一行 lib xN，保留控制流与字段读写。
用法: python tools/rd.py <exe> <startVA> <endVA> [--all]
默认从第一个行号槽开始；--all 从 startVA 开始打印。
"""
import re, subprocess, sys

def load(exe, s, e):
    out = subprocess.run(['objdump', '-d', '--start-address=%#x' % s, '--stop-address=%#x' % e, exe],
                         capture_output=True, text=True).stdout
    ins = []
    for l in out.splitlines():
        m = re.match(r'\s+([0-9a-f]+):\t[0-9a-f ]+\t(\S+)\s*(.*)$', l)
        if m:
            ins.append((int(m.group(1), 16), m.group(2), m.group(3).strip()))
    return ins

LIB = (0x140e00000, 0x14200000)          # 库/常量区
KEEP = {'call', 'jmp', 'jmpq', 'je', 'jne', 'jbe', 'ja', 'jb', 'jae', 'jg', 'jl', 'jge', 'jle',
        'test', 'cmp', 'cmpb', 'cmpl', 'comisd', 'comiss', 'addsd', 'subsd', 'mulsd', 'divsd',
        'xorps', 'pxor', 'movaps', 'movsd', 'ret', 'nop', 'lea'}

def is_lib_ref(op, rest):
    if op.startswith('j') or op in ('ret',):
        return False
    for h in re.findall(r'0x([0-9a-f]{6,})', rest):
        v = int(h, 16)
        if LIB[0] <= v < LIB[1]:
            return True
    return False

def main():
    exe, s, e = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    all_ = '--all' in sys.argv
    ins = load(exe, s, e)
    if not all_:
        idx = [i for i, (a, o, r) in enumerate(ins) if o == 'movl' and r.startswith('$0x')]
        if idx:
            ins = ins[idx[0]:]
    run = 0
    for a, o, r in ins:
        if is_lib_ref(o, r) and o not in ('lea',):
            run += 1
            continue
        if is_lib_ref(o, r):
            run += 1
            continue
        if run:
            print('   ...lib x%d' % run)
            run = 0
        print('%x %s %s' % (a, o, r))
    if run:
        print('   ...lib x%d' % run)

main()
