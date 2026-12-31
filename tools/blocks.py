#!/usr/bin/env python3
"""基本块切分：读 objdump 文本，按跳转/返回/调用后落点切块，标 kind/target/rows。

用法: python blocks.py <asm文件> [--out tsv]
kind: jcc/jmp/ret/call/term(不可达收尾)/plain
rows: 该块内出现的行号槽（$0xNNN 写进 0x40(%rsp) 的立即数，十进制）
"""
import re, sys, argparse

LINE_RE = re.compile(r'^\s*([0-9a-f]+):\t([0-9a-f ]+)\t(\S.*)$')
ROW_RE = re.compile(r'\$0x([0-9a-f]{2,3})\b.*0x40\(%rsp\)')
TGT_RE = re.compile(r'^\s*([a-z]+)\s+(.*)$')


def parse(path):
    ins = []
    for l in open(path, errors='ignore'):
        m = LINE_RE.match(l.rstrip('\n'))
        if m:
            ins.append([int(m.group(1), 16), len(m.group(2).split()), m.group(3).strip()])
    return ins


def split(ins):
    starts = {ins[0][0]} if ins else set()
    for va, nb, op in ins[:-1]:
        m = TGT_RE.match(op)
        if not m:
            continue
        mn, rest = m.group(1), m.group(2)
        if mn.startswith('j') or mn in ('ret', 'retq'):
            starts.add(va + nb)
        elif mn == 'call':
            starts.add(va + nb)  # 调用后也切一块，便于按调用聚集
    order = [va for va, _, _ in ins]
    idx = {va: i for i, va in enumerate(order)}
    blocks = []
    cur = None
    blocks_list = []
    for va, nb, op in ins:
        if va in starts:
            if cur:
                blocks_list.append(cur)
            cur = {'start': va, 'rows': set(), 'ins': []}
        if cur is None:
            cur = {'start': va, 'rows': set(), 'ins': []}
        cur['ins'].append((va, nb, op))
        m = ROW_RE.search(op)
        if m:
            cur['rows'].add(int(m.group(1), 16))
    if cur:
        blocks_list.append(cur)

    out = []
    for i, b in enumerate(blocks_list):
        last_va, last_nb, last_op = b['ins'][-1]
        end = last_va + last_nb
        m = TGT_RE.match(last_op)
        mn = m.group(1) if m else ''
        kind, target = 'plain', ''
        if mn == 'ret' or mn == 'retq':
            kind = 'ret'
        elif mn == 'jmp':
            kind = 'jmp'
            target = m.group(2).split()[0]
        elif mn.startswith('j'):
            kind = 'jcc'
            target = m.group(2).split()[0]
        elif mn == 'call' and i + 1 < len(blocks_list) and False:
            kind = 'call'
        out.append({
            'idx': i, 'start': b['start'], 'end': end,
            'bytes': end - b['start'], 'ins': len(b['ins']),
            'rows': sorted(b['rows']), 'kind': kind, 'target': target,
        })
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('asm')
    ap.add_argument('--out', default=None)
    a = ap.parse_args()
    ins = parse(a.asm)
    bl = split(ins)
    total = sum(b['bytes'] for b in bl)
    print(f'ins={len(ins)} bytes={total} blocks={len(bl)}')
    rows = sorted({r for b in bl for r in b['rows']})
    print(f'rows={len(rows)} range={rows[0]}..{rows[-1]}' if rows else 'rows=0')
    lines = ['idx\tstart\tend\tbytes\tins\trows\tkind\ttarget']
    for b in bl:
        lines.append('\t'.join(map(str, [
            b['idx'], hex(b['start']), hex(b['end']), b['bytes'], b['ins'],
            ','.join(map(str, b['rows'])), b['kind'], b['target']])))
    txt = '\n'.join(lines) + '\n'
    if a.out:
        open(a.out, 'w').write(txt)
        print('wrote', a.out)


if __name__ == '__main__':
    main()
