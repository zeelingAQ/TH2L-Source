#!/usr/bin/env python3
"""对两个 exe 做「方法级指令模式」比对：调用目标集合 / 字段偏移集合 / SSE-AVX 展开 / 循环。

用法:
  python tools/instrpat.py <exe> <Class.method>[,<Class.method>...]   打印单个方法的画像
  python tools/instrpat.py --cmp <exeA> <exeB> <Class> <method>        同方法两侧对比
  python tools/instrpat.py --stubs <exe> [--threshold N]               全库空桩指纹扫描
"""
import sys, struct, collections, bisect
sys.path.insert(0, '/home/user/src/tools')
from framecount import sections, func_ranges, frame_at
from capstone import Cs, CS_ARCH_X86, CS_MODE_64, CS_GRP_CALL, CS_GRP_JUMP, CS_GRP_RET
from capstone.x86 import X86_OP_MEM, X86_OP_REG, X86_OP_IMM

SSE = ('xmm', 'ymm')
# 栈帧记账 + 入口样板：hxcpp 每个函数开头的固定序列
def analyze(buf, secs, ranges, starts, framemap, s, e):
    """返回 (指令数, 非样板指令数, 调用目标, 内存位移集合, sse数, 循环数, 样板识别)"""
    tr = [x for x in secs if x[0] == '.text'][0]
    base, raw = tr[1], tr[3]
    off = raw + (s - base)
    code = buf[off:off + (e - s)]
    md = Cs(CS_ARCH_X86, CS_MODE_64); md.detail = True
    ins = list(md.disasm(code, s))
    calls = []; disps = collections.Counter(); sse = 0; loops = 0; frame_lea = 0
    logic = 0; writes = 0; jcc = 0
    for i in ins:
        mn = i.mnemonic
        if any(r in i.op_str for r in SSE): sse += 1
        if mn == 'lea' and i.operands and i.operands[0].type == X86_OP_REG and i.operands[1].type == X86_OP_MEM \
           and i.operands[1].mem.base == 0x29 or (mn == 'lea' and 'rip' in i.op_str):
            # lea reg,[rip+X] —— hxcpp StackFrame 记账
            tgt = i.operands[1].mem.disp + i.address + i.size if i.operands[1].mem.base == 0x29 else 0
            if tgt and frame_at(buf, secs, tgt):
                frame_lea += 1; continue
        if i.group(CS_GRP_CALL):
            if i.operands and i.operands[0].type == X86_OP_IMM:
                calls.append(i.operands[0].imm)
            else:
                calls.append(-1)
        if i.group(CS_GRP_JUMP):
            jcc += 1
            if i.operands and i.operands[0].type == X86_OP_IMM and i.operands[0].imm < i.address:
                loops += 1
        if i.group(CS_GRP_RET): pass
        # 字段偏移：内存操作数里的 disp（排除 rip 相对）
        for op in i.operands:
            if op.type == X86_OP_MEM and op.mem.base not in (0x29, 0) and op.mem.disp:
                disps[op.mem.disp] += 1
            if op.type == X86_OP_MEM and op.mem.base not in (0x29, 0):
                if mn.startswith('mov') or mn.startswith('and') or mn.startswith('or'):
                    if len(i.operands) > 1 and i.operands[0].type == X86_OP_MEM: writes += 1
    logic = len(ins) - frame_lea
    return dict(n=len(ins), logic=logic, calls=calls, disps=disps, sse=sse, loops=loops,
                frame_lea=frame_lea, jcc=jcc, writes=writes)


def load(exe):
    buf = open(exe, 'rb').read()
    ib, secs = sections(buf)
    ranges, starts = func_ranges(buf, secs, ib)
    tn, tb, tsz, tr, trs = [x for x in secs if x[0] == '.text'][0]
    blob = buf[tr:tr + trs]; best = {}; i = 0; L = len(blob)
    while i < L - 7:
        if blob[i] in (0x48, 0x4c, 0x49, 0x4d) and blob[i + 1] == 0x8d and (blob[i + 2] & 0xc7) == 0x05:
            va = tb + i; tgt = va + 7 + struct.unpack_from('<i', blob, i + 3)[0]
            fr = frame_at(buf, secs, tgt)
            if fr:
                fn = func_of(ranges, starts, va)
                if fn and (fn not in best or va < best[fn][0]): best[fn] = (va, fr)
            i += 7; continue
        i += 1
    return buf, secs, ranges, starts, best


def func_of(ranges, starts, va):
    i = bisect.bisect_right(starts, va) - 1
    if 0 <= i < len(ranges) and ranges[i][0] <= va < ranges[i][1]:
        return ranges[i][0]
    return None


def label_for(bufA, secsA, rangesA, startsA, bestA, va):
    fn = func_of(rangesA, startsA, va)
    if fn is None: return 'ext'
    if fn in bestA: return '%s.%s' % (bestA[fn][1][0], bestA[fn][1][1])
    return 'anon'
