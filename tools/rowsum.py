#!/usr/bin/env python3
"""按行锚点汇总（行 → 调用/名字串/字段偏移/常量），用于快速写 Haxe。

用法: python rowsum.py <asm> <exe> [--from 0x.. --to 0x..]
输出每行一段：CALL=… NAME=… OFF=… IMM=…
"""
import re, sys, argparse
sys.path.insert(0, '/home/user/src/tools')
from peva import PE

CALL_RE = re.compile(r'call\s+(\*?0x[0-9a-f]+)(?:\(%rip\))?[^\#]*\#\s+(0x[0-9a-f]+)|call\s+(0x[0-9a-f]+)')
ROW_RE = re.compile(r'\$0x([0-9a-f]{2,3}),0x40\(%rsp\)')
LEA_RE = re.compile(r'lea\s+0x[0-9a-f]+\(%rip\),%\w+\s+#\s+(0x[0-9a-f]+)')
OFF_RE = re.compile(r'(0x[0-9a-f]+)\(%r(?:12|13|15|bx|si|di|14)\)')
IMM_RE = re.compile(r'\$0x([0-9a-f]+),')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('asm'); ap.add_argument('exe')
    ap.add_argument('--from', dest='lo', default=None)
    ap.add_argument('--to', dest='hi', default=None)
    a = ap.parse_args()
    pe = PE(a.exe)
    lo = int(a.lo, 16) if a.lo else 0
    hi = int(a.hi, 16) if a.hi else 1 << 64
    ins = []
    for l in open(a.asm, errors='ignore'):
        m = re.match(r'\s*([0-9a-f]+):\t([0-9a-f ]+)\t(\S.*)', l)
        if m:
            ins.append((int(m.group(1), 16), m.group(3).strip()))
    cur = None
    rows = []
    for va, op in ins:
        if not (lo <= va < hi):
            continue
        m = ROW_RE.search(op)
        if m:
            cur = {'row': int(m.group(1), 16), 'addr': va, 'call': [], 'name': [], 'off': set(), 'imm': []}
            rows.append(cur)
        if cur is None:
            continue
        # 名字串（lea 到字符串数据）
        for lm in LEA_RE.finditer(op):
            tgt = int(lm.group(1), 16)
            nm = pe.name_at(tgt)
            if nm and len(nm) <= 24 and re.match(r'^[A-Za-z_][\w ]*$', nm):
                cur['name'].append(nm)
            else:
                s = pe.rd(tgt, 16)
                s = s.split(b'\0')[0]
                if s and all(32 <= c < 127 for c in s) and 1 <= len(s) <= 24:
                    cur['name'].append(s.decode())
        cm = CALL_RE.search(op)
        if cm:
            t = cm.group(1) or cm.group(3)
            if t.startswith('*'):
                cur['call'].append('*' + t[1:])
            else:
                cur['call'].append(t)
        for om in OFF_RE.finditer(op):
            cur['off'].add(int(om.group(1), 16))
        if 'movl   $0x' in op or 'movl   $0x' in op:
            im = IMM_RE.search(op)
            if im:
                v = int(im.group(1), 16)
                if 0 <= v <= 0x40:
                    cur['imm'].append(v)
    for r in rows:
        print(f"行{r['row']} @{hex(r['addr'])}")
        if r['call']:
            print('  CALL', ' '.join(r['call']))
        if r['name']:
            print('  NAME', ' '.join(dict.fromkeys(r['name'])))
        if r['off']:
            print('  OFF ', ' '.join(hex(o) for o in sorted(r['off'])))
        if r['imm']:
            print('  IMM ', ' '.join(str(i) for i in r['imm']))


if __name__ == '__main__':
    main()
