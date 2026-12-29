#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""统计 hxcpp 编译出的 .obj 里各段体积，定位「.rdata 里近 1MB 全零」来自哪个源文件。

为什么需要这个：lime.ndll 的导出表已与官方 4651 个完全一致，剩下的差全在数据段
（我们 .rdata 3,327,020 vs 官方 2,227,938，其中近 1MB 是零字节；.data vsize 158,696
vs 官方 710,124）。链接后的 PE 没有符号，只能回到 obj：obj 的段表直接写明每个编译
单元往 .rdata/.data 里放了多少字节，按 raw size 排行即可指到具体 .c/.cpp。

用法: python3 tools/obj_report.py <obj 目录> [topN]
"""
import os
import struct
import sys


def coff_sections(path):
    try:
        with open(path, "rb") as f:
            d = f.read()
    except Exception:
        return []
    if len(d) < 20:
        return []
    # hxcpp 用 cl.exe /bigobj，产物是 ANON_OBJECT_HEADER_BIGOBJ（56 字节头），
    # 节表从 56 开始、节数在 offset 44；普通 COFF 才是 20+optsz。第一版没判断格式，
    # 结果节表整体错位，读出来的段体积是几十 GB 的垃圾值。
    is_big = False
    try:
        sig1 = struct.unpack_from("<H", d, 0)[0]
        sig2 = struct.unpack_from("<H", d, 2)[0]
        is_big = (sig1 == 0 and sig2 == 0xFFFF)
    except Exception:
        pass
    try:
        if is_big:
            nsec = struct.unpack_from("<I", d, 44)[0]
            off = 56
        else:
            nsec = struct.unpack_from("<H", d, 2)[0]
            optsz = struct.unpack_from("<H", d, 16)[0]
            off = 20 + optsz
    except Exception:
        return []
    if nsec <= 0 or nsec > 200:
        return []
    out = []
    for i in range(nsec):
        o = off + 40 * i
        if o + 40 > len(d):
            break
        name = d[o:o + 8].rstrip(b"\x00").decode("latin1")
        try:
            vsize, va, rawsize, rawptr = struct.unpack_from("<IIII", d, o + 8)
        except Exception:
            break
        out.append((name, vsize, rawsize))
    return out


def main():
    if len(sys.argv) < 2:
        print("usage: obj_report.py <obj dir> [topN]")
        return 1
    root = sys.argv[1]
    topn = int(sys.argv[2]) if len(sys.argv) > 2 else 25
    rows = []
    total = {}
    for dirpath, _, files in os.walk(root):
        for fn in files:
            if not fn.lower().endswith(".obj"):
                continue
            p = os.path.join(dirpath, fn)
            secs = coff_sections(p)
            if not secs:
                continue
            m = {}
            for name, vsize, rawsize in secs:
                key = name[1:] if name.startswith(".") else name
                m[key] = m.get(key, 0) + rawsize
                total[key] = total.get(key, 0) + rawsize
            rows.append((m.get("rdata", 0), m.get("data", 0), m.get("bss", 0), os.path.getsize(p), p))

    print("== 段体积合计 ==")
    for k in sorted(total, key=lambda x: -total[x])[:10]:
        print("  %-10s %10d" % (k, total[k]))

    print("\n== .rdata 最大的 %d 个 obj ==" % topn)
    for r, da, bs, sz, p in sorted(rows, reverse=True)[:topn]:
        print("  rdata %8d  data %7d  bss %7d  file %9d  %s" % (r, da, bs, sz, p))

    print("\n== .data 最大的 %d 个 obj ==" % topn)
    for r, da, bs, sz, p in sorted(rows, key=lambda x: -x[1])[:topn]:
        print("  rdata %8d  data %7d  bss %7d  file %9d  %s" % (r, da, bs, sz, p))
    return 0


if __name__ == "__main__":
    sys.exit(main())
