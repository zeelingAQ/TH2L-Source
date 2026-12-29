#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""给 hxcpp 的 msvc-toolchain.xml 注入 /MAP 链接选项（取证用）。

为什么要改 hxcpp 源码而不是传 define：`lime rebuild windows -D HXCPP_PDB_FILE=...`
实测进不了 hxcpp 的 msvc toolchain（rebuild.log 里 0 次），hxcpp 只认自己 Build.xml
里读到的 define，所以直接在 xml 上插一行最稳。

用法: python3 tools/patch_map_flag.py <msvc-toolchain.xml> [map 文件名]
"""
import io
import os
import sys

ANCHOR = '  <flag value="-LTCG" if="HXCPP_OPTIMIZE_LINK" unless="debug || HXCPP_LTCG_INCREMENTAL"/>'
BOM = "\ufeff"


def main():
    if len(sys.argv) < 2:
        print("usage: patch_map_flag.py <msvc-toolchain.xml> [mapname]")
        return 1
    path = sys.argv[1]
    name = sys.argv[2] if len(sys.argv) > 2 else "lime.map"
    flag = '  <flag value="-map:%s" />' % name
    if not os.path.exists(path):
        print("WARN: not found: %s" % path)
        return 0
    raw = io.open(path, "rb").read()
    had_bom = raw.startswith(b"\xef\xbb\xbf")
    s = raw.decode("utf-8-sig", "surrogateescape")
    if flag in s:
        print("already patched, map flag count = %d" % s.count("-map:"))
        return 0
    if ANCHOR not in s:
        print("WARN: anchor not found, file left untouched")
        return 0
    s = s.replace(ANCHOR, ANCHOR + "\r\n" + flag if "\r\n" in s else ANCHOR + "\n" + flag)
    out = (BOM + s) if had_bom else s
    io.open(path, "wb").write(out.encode("utf-8", "surrogateescape"))
    print("patched, map flag count = %d" % s.count("-map:"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
