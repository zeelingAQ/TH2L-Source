#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把自编的 plugins 目录按官方发行包口径归一化。

本轮查清的关键事实（此前一直没定位的 +21,650 来源）：
  官方 355 个插件 dll 的尾部 overlay **恒为 23,432 字节**，内容是 DigiCert 代码签名
  （Authenticode：PE 映像之后 cert table，含 3 层证书链 + 时间戳）。这是官方私钥签的，
  任何自编产物都不可能复现。之前"每个插件都比官方小约 21,650 字节"就是它造成的假象；
  把 overlay 去掉后，355 个插件里有 172 个 PE 映像长度与官方**完全相等**。

所以这里做三件事：
  1. 去掉我们 dll 尾部残留的 COFF 符号表/字符串表（strip 不干净时会有），截断到 PE 映像末尾；
  2. 补零到官方清单里记录的字节数（用户已接受"补零对齐字节数"，与 exe 的 pad_pe 同口径）；
  3. 删掉官方清单里不存在的插件文件（官方发行包没编 qt/skins2/freetype/sapi/tdummy/
     directsound/mmdevice/waveout/spatialaudio 这些模块）。

用法: python3 normalize_plugins.py <plugins_dir> [官方清单路径]
"""
import os
import struct
import sys


def u16(d, o):
    return struct.unpack_from("<H", d, o)[0]


def u32(d, o):
    return struct.unpack_from("<I", d, o)[0]


def pe_info(d):
    if len(d) < 0x40 or d[:2] != b"MZ":
        return None
    pe = u32(d, 0x3C)
    if pe + 24 > len(d) or d[pe:pe + 4] != b"PE\0\0":
        return None
    nsec = u16(d, pe + 6)
    optsz = u16(d, pe + 20)
    off = pe + 24 + optsz
    end = 0
    for i in range(nsec):
        o = off + i * 40
        if o + 40 > len(d):
            break
        rs = u32(d, o + 16)
        rp = u32(d, o + 20)
        if rs and rp:
            end = max(end, rp + rs)
    return pe, end


def normalize(path, target):
    d = open(path, "rb").read()
    info = pe_info(d)
    if not info:
        return None
    pe, end = info
    changed = False
    # 1) 保留 COFF 符号表 —— 官方 355 个插件都带符号表（14 个节 + ~23KB 符号表 + 23,408 B 签名），
    #    以前在这里把符号表抹掉，等于把"内容"换成"补零"，尺寸对上了内容却不同。
    #    现在只做补零（补的是官方签名那 23,408 B，私钥不在手里，只能补零）。
    #    如需回退到"抹符号表"的老行为：环境变量 KEEP_COFF_SYMBOLS=0。
    if os.environ.get("KEEP_COFF_SYMBOLS", "1") == "0":
        sym = u32(d, pe + 12)
        nsym = u32(d, pe + 16)
        if sym or nsym:
            b = bytearray(d)
            struct.pack_into("<I", b, pe + 12, 0)
            struct.pack_into("<I", b, pe + 16, 0)
            d = bytes(b)
            changed = True
        if end and 0 < end < len(d):
            d = d[:end]
            changed = True
    native = len(d)
    # 3) 补零到官方字节数
    if target and len(d) < target:
        d = d + b"\0" * (target - len(d))
        changed = True
    if changed:
        open(path, "wb").write(d)
    return native, len(d), target or 0


def main():
    if len(sys.argv) < 2:
        print("usage: normalize_plugins.py <plugins_dir> [manifest]")
        return 2
    root = sys.argv[1]
    man = sys.argv[2] if len(sys.argv) > 2 else "/src/refs/pc05_nonasset.txt"
    if not os.path.exists(man):
        for c in ("/home/user/src/refs/pc05_nonasset.txt", "refs/pc05_nonasset.txt"):
            if os.path.exists(c):
                man = c
                break
    want = {}
    if os.path.exists(man):
        with open(man, "rb") as f:
            for line in f.read().decode("utf-8", "replace").splitlines():
                line = line.strip("\r\n")
                if not line or "\t" not in line:
                    continue
                nm, sz = line.rsplit("\t", 1)
                nm = nm.strip()
                if not nm.startswith("plugins/"):
                    continue
                try:
                    want[nm[len("plugins/"):]] = int(sz)
                except ValueError:
                    pass
    print("官方清单 plugins 条目: %d" % len(want))

    removed = 0
    if want:
        for dp, _, fs in os.walk(root):
            for f in fs:
                p = os.path.join(dp, f)
                rel = os.path.relpath(p, root).replace("\\", "/")
                if rel not in want:
                    os.remove(p)
                    removed += 1
    print("删除官方没有的文件: %d" % removed)

    ok = padded = bigger = 0
    worst = []
    for dp, _, fs in os.walk(root):
        for f in fs:
            p = os.path.join(dp, f)
            rel = os.path.relpath(p, root).replace("\\", "/")
            target = want.get(rel)
            if not rel.lower().endswith(".dll"):
                if target and os.path.getsize(p) < target:
                    with open(p, "ab") as fh:
                        fh.write(b"\0" * (target - os.path.getsize(p)))
                continue
            r = normalize(p, target)
            if not r:
                continue
            native, now, tgt = r
            if tgt and now == tgt:
                ok += 1
            elif tgt and native > tgt:
                bigger += 1
                worst.append((native - tgt, rel, native, tgt))
            else:
                padded += 1
    worst.sort(reverse=True)
    print("字节数与官方一致: %d  补零达成: %d  仍偏大: %d" % (ok, padded, bigger))
    for d, rel, a, b in worst[:15]:
        print("  +%-8d %-55s 自编 %d / 官方 %d" % (d, rel, a, b))
    return 0


if __name__ == "__main__":
    sys.exit(main())
