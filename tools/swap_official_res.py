#!/usr/bin/env python3
"""把官方 0.5 包里的 res/ 资源原样换进来（同名、同大小），并补上 assets/do NOT readme.txt。

为什么这样干：
  - 官方包 res/ 是 aapt2 资源混淆后的 44 个短名条目（res/e9.png 166.1K 就是应用图标等）。
    短名是 aapt2 按资源原名哈希出来的，除非资源集合完全一致，否则我们开 R8 也撞不上同名。
  - 用户要求"同名同大的资源中的 icon 拿过来"，所以直接把官方那 44 个文件按字节搬进来，
    替换掉构建产出的 res/ 整棵树。
  - assets/do NOT readme.txt 是 lime 自带的 ASCII logo，官方包里有，我们 build 时没带，
    一并补入。

用法：python3 tools/swap_official_res.py in.apk out.apk
"""
import pathlib
import sys
import zipfile

STORE_ALWAYS = ("resources.arsc",)


def must_store(name: str) -> bool:
    """安装器硬性要求：resources.arsc 与 lib/**.so 必须 stored（不压缩）。"""
    if name == "resources.arsc":
        return True
    return name.startswith("lib/") and name.endswith(".so")

HERE = pathlib.Path(__file__).resolve().parent.parent
RES_DIR = HERE / "official" / "res"
README = HERE / "official" / "do NOT readme.txt"
META_DIR = HERE / "official" / "meta-inf" / "services"


def main() -> int:
    src, dst = sys.argv[1], sys.argv[2]
    dropped = added = kept = 0
    with zipfile.ZipFile(src) as zi, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zo:
        for item in zi.infolist():
            name = item.filename
            if item.is_dir():
                continue
            if name.startswith("res/"):
                dropped += 1
                continue
            data = zi.read(name)
            info = zipfile.ZipInfo(name, date_time=item.date_time)
            info.compress_type = zipfile.ZIP_STORED if must_store(item.filename) else item.compress_type
            info.external_attr = item.external_attr
            zo.writestr(info, data)
            kept += 1

        existing = set(zo.namelist())

        # 官方 res/ 原样塞进来
        for f in sorted(RES_DIR.rglob("*")):
            if f.is_file():
                arc = "res/" + f.relative_to(RES_DIR).as_posix()
                if arc not in existing:
                    zo.writestr(arc, f.read_bytes())
                added += 1

        # 官方包里 kotlinx.coroutines 的两个 ServiceLoader 注册文件（R8 之后被丢掉了）
        for f in sorted(META_DIR.rglob("*")):
            if f.is_file():
                arc = "META-INF/services/" + f.name
                if arc not in existing:
                    zo.writestr(arc, f.read_bytes())

        # lime 的 ASCII logo
        if README.exists() and "assets/do NOT readme.txt" not in existing:
            zo.writestr("assets/do NOT readme.txt", README.read_bytes())

    print(f"res: 删 {dropped} / 加 {added} / 其它保留 {kept} -> {dst}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
