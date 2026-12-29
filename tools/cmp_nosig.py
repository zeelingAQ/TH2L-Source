#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""去掉签名（PE 尾部 overlay）之后，逐条对比官方发行包与自编产物的程序文件。

口径（用户定的）：
  - 官方 355 个插件 dll 尾部恒有 23,432 B 的 DigiCert Authenticode 签名，
    这部分不可能复刻，比较时双方都剥掉 overlay，只比 PE 映像本体。
  - "内容一致、顺序不一致可以"：导出/导入/资源按集合比，不看排列顺序。
  - 映像本体除了比长度、节表，也比逐字节（sha1）。

用法: python3 cmp_nosig.py <我们的bin目录> [插件目录]
"""
import hashlib
import os
import sys

import pefile

OFFICIAL = {
    "exe": "/home/user/official_exe/FreakEngine.exe",
    "ndll": "/home/user/official_pc/lime.ndll",
    "vlc": "/home/user/official_pc/libvlc.dll",
    "vlccore": "/home/user/official_pc/libvlccore.dll",
    "plugins": "/home/user/pcofficial/plugins",
    "manifest": "/home/user/offman/manifest",
}


def img(path):
    """返回 (PE映像字节, 节表签名, 导出名集合, 导入映射, 资源签名, 文件总长)"""
    pe = pefile.PE(path, fast_load=True)
    d = open(path, "rb").read()
    end = 0
    for s in pe.sections:
        if s.SizeOfRawData and s.PointerToRawData:
            end = max(end, s.PointerToRawData + s.SizeOfRawData)
    body = d[:end] if end else d
    secs = tuple((s.Name.rstrip(b"\0").decode("latin1"), s.Misc_VirtualSize, s.SizeOfRawData)
                 for s in pe.sections)
    exports = set()
    imports = {}
    res = ()
    try:
        pe.parse_data_directories(directories=[0, 1, 2])
    except Exception:
        pass
    try:
        for e in pe.DIRECTORY_ENTRY_EXPORT.symbols:
            if e.name:
                exports.add(e.name.decode("latin1"))
    except Exception:
        pass
    try:
        for m in pe.DIRECTORY_ENTRY_IMPORT:
            imports[m.dll.decode("latin1").upper()] = set(
                (i.name or b"").decode("latin1") for i in m.imports)
    except Exception:
        pass
    try:
        items = []
        for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
            for i in t.directory.entries:
                nm = i.id if i.id is not None else str(i.name)
                for l in i.directory.entries:
                    items.append((t.id, nm, l.id, l.data.struct.Size))
        res = tuple(sorted(map(str, items)))
    except Exception:
        pass
    pe.close()
    return {
        "body": body,
        "sha": hashlib.sha1(body).hexdigest(),
        "secs": secs,
        "exports": exports,
        "imports": imports,
        "res": res,
        "size": len(d),
        "body_len": len(body),
    }


def rel_map(root_plugins):
    m = {}
    for dp, _, fs in os.walk(root_plugins):
        for f in fs:
            if f.lower().endswith(".dll"):
                p = os.path.join(dp, f)
                m[os.path.relpath(p, root_plugins).replace("\\", "/")] = p
    return m


def main():
    ours_bin = sys.argv[1] if len(sys.argv) > 1 else "/home/user/pcrun2/bin/windows/bin"
    ours_pl = sys.argv[2] if len(sys.argv) > 2 else "/home/user/work/vlc2/built/plugins"
    off = rel_map(OFFICIAL["plugins"])
    our = rel_map(ours_pl)
    print("插件数: 官方 %d / 我们 %d，共同 %d" % (len(off), len(our), len(set(off) & set(our))))

    stat = dict(n=0, body_len_eq=0, secs_eq=0, exp_eq=0, imp_eq=0, res_eq=0, sha_eq=0, err=0)
    worst = []
    for k in sorted(set(off) & set(our)):
        try:
            a = img(off[k])
            b = img(our[k])
        except Exception as e:
            stat["err"] += 1
            worst.append((10 ** 9, k, "解析失败 %s" % e))
            continue
        stat["n"] += 1
        ok_len = a["body_len"] == b["body_len"]
        ok_sec = a["secs"] == b["secs"]
        ok_exp = a["exports"] == b["exports"]
        ok_imp = a["imports"] == b["imports"]
        ok_res = a["res"] == b["res"]
        ok_sha = a["sha"] == b["sha"]
        stat["body_len_eq"] += ok_len
        stat["secs_eq"] += ok_sec
        stat["exp_eq"] += ok_exp
        stat["imp_eq"] += ok_imp
        stat["res_eq"] += ok_res
        stat["sha_eq"] += ok_sha
        if not (ok_len and ok_sec and ok_sha):
            worst.append((abs(b["body_len"] - a["body_len"]), k, b["body_len"] - a["body_len"]))
    n = stat["n"] or 1
    print()
    print("== 355 个插件，剥掉签名后的对比")
    print("  PE 映像长度相同      %4d / %d  (%.1f%%)" % (stat["body_len_eq"], n, 100.0 * stat["body_len_eq"] / n))
    print("  节表完全一致          %4d / %d  (%.1f%%)" % (stat["secs_eq"], n, 100.0 * stat["secs_eq"] / n))
    print("  导出名集合一致        %4d / %d  (%.1f%%)" % (stat["exp_eq"], n, 100.0 * stat["exp_eq"] / n))
    print("  导入集合一致          %4d / %d  (%.1f%%)" % (stat["imp_eq"], n, 100.0 * stat["imp_eq"] / n))
    print("  资源表一致            %4d / %d  (%.1f%%)" % (stat["res_eq"], n, 100.0 * stat["res_eq"] / n))
    print("  映像逐字节相同        %4d / %d  (%.1f%%)" % (stat["sha_eq"], n, 100.0 * stat["sha_eq"] / n))
    print("  解析失败              %4d" % stat["err"])
    worst.sort(reverse=True)
    print()
    print("== 映像长度差最大的 12 个（正数=我们偏大）")
    shown = 0
    for d, k, delta in worst:
        if shown >= 12:
            break
        print("  %+9s  %s" % (delta, k))
        shown += 1

    print()
    print("== 三个主件")
    for label, p_off, p_our in [
        ("FreakEngine.exe", OFFICIAL["exe"], os.path.join(ours_bin, "FreakEngine.exe")),
        ("lime.ndll", OFFICIAL["ndll"], os.path.join(ours_bin, "lime.ndll")),
        ("libvlc.dll", OFFICIAL["vlc"], os.path.join(ours_bin, "libvlc.dll")),
        ("libvlccore.dll", OFFICIAL["vlccore"], os.path.join(ours_bin, "libvlccore.dll")),
    ]:
        if not os.path.exists(p_our):
            print("  %-16s 缺我们的文件: %s" % (label, p_our))
            continue
        try:
            a = img(p_off)
            b = img(p_our)
        except Exception as e:
            print("  %-16s 解析失败 %s" % (label, e))
            continue
        print("  %-16s 文件 %d/%d  映像 %d/%d  长度%s  节表%s  导出%s  导入%s  字节%s" % (
            label, b["size"], a["size"], b["body_len"], a["body_len"],
            "同" if a["body_len"] == b["body_len"] else "差",
            "同" if a["secs"] == b["secs"] else "差",
            "%d/%d" % (len(b["exports"]), len(a["exports"])),
            "%d/%d" % (len(b["imports"]), len(a["imports"])),
            "同" if a["sha"] == b["sha"] else "差"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
