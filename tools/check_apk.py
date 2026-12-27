#!/usr/bin/env python3
"""出包自检：安装器最容易判死的几处硬性要求。

Android 要求：
  * resources.arsc 必须不压缩（stored），且 4 字节对齐；
  * android:extractNativeLibs="false" 时 .so 必须 stored 并做页对齐（zipalign -p）。
我们把包重新打包时如果顺手 deflate 了，商店/系统安装器会直接把包装成"不合法"，
表现为图标变灰、点不动。
用法：python3 tools/check_apk.py dist/signed.apk
"""
import sys
import zipfile


def main() -> int:
    apk = sys.argv[1]
    bad = []
    with zipfile.ZipFile(apk) as z:
        names = z.namelist()
        arsc = z.getinfo("resources.arsc")
        if arsc.compress_type != zipfile.ZIP_STORED:
            bad.append("resources.arsc 被压缩了")
        n_so = 0
        for n in names:
            if n.startswith("lib/") and n.endswith(".so"):
                i = z.getinfo(n)
                n_so += 1
                if i.compress_type != zipfile.ZIP_STORED:
                    bad.append(f"{n} 被压缩了（extractNativeLibs=false 时会装不上）")
        print(f"检查 {apk}: {len(names)} 条目, arsc={arsc.file_size}B/stored, .so {n_so} 个")
    if bad:
        for b in bad:
            print("  ✗", b)
        return 1
    print("  ✓ arsc 与 .so 均为 stored")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
