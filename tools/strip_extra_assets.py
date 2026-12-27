#!/usr/bin/env python3
"""剔掉官方 0.5 包里不存在的多余资源条目。

官方 FreakEngine-release.apk 里没有任何 assets/flixel/** 与 assets/flxanimate/**。
我们包里之所以有，是 flixel/flxanimate 的 include.xml 写了 embed="true"，
lime 既编进 .so 又顺手拷了一份到 assets。
已验证：官方 .so 里有 nokiafc22 字体串，官方 .so 里也有 flxanimate/images/indicator，
即这些资源确实内嵌在二进制里，删掉文件不会影响运行。

用法：python3 tools/strip_extra_assets.py in.apk out.apk
"""
import sys
import zipfile

STORE_ALWAYS = ("resources.arsc",)


def must_store(name: str) -> bool:
    """安装器硬性要求：resources.arsc 与 lib/**.so 必须 stored（不压缩）。"""
    if name == "resources.arsc":
        return True
    return name.startswith("lib/") and name.endswith(".so")

DROP_PREFIXES = ("assets/flixel/", "assets/flxanimate/")


def main() -> int:
    src, dst = sys.argv[1], sys.argv[2]
    kept = dropped = 0
    with zipfile.ZipFile(src) as zi, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zo:
        for item in zi.infolist():
            if item.filename.startswith(DROP_PREFIXES) and not item.is_dir():
                dropped += 1
                continue
            data = zi.read(item.filename)
            info = zipfile.ZipInfo(item.filename, date_time=item.date_time)
            info.compress_type = zipfile.ZIP_STORED if must_store(item.filename) else item.compress_type
            info.external_attr = item.external_attr
            zo.writestr(info, data)
            kept += 1
    print(f"kept={kept} dropped={dropped} -> {dst}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
