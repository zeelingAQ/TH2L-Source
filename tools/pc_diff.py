#!/usr/bin/env python3
"""把 PC 产物与官方 0.5 电脑版逐条比对（只比程序部分，assets/ 内部不参与）。

基线 refs/pc05_nonasset.txt：官方 zip 里 368 个非 assets/ 条目（路径\tsize）。
用法：python3 tools/pc_diff.py export/windows/bin
"""
import os
import sys


def load_ref(path="refs/pc05_nonasset.txt"):
    ref = {}
    with open(path, encoding="utf-8") as f:
        for line in f:
            line = line.rstrip("\n")
            if not line:
                continue
            p, s = line.split("\t")
            ref[p] = int(s)
    return ref


def scan(root, skip_name="FreakEngine.exe"):
    got = {}
    for dp, _dn, fs in os.walk(root):
        for f in fs:
            full = os.path.join(dp, f)
            rel = os.path.relpath(full, root).replace("\\", "/")
            if rel.startswith("assets/"):
                continue
            got[rel] = os.path.getsize(full)
    return got


def main() -> int:
    try:
        sys.stdout.reconfigure(encoding='utf-8')
    except Exception:
        pass
    root = sys.argv[1] if len(sys.argv) > 1 else "export/windows/bin"
    ref = load_ref()
    got = scan(root)
    miss = sorted(set(ref) - set(got))
    extra = sorted(set(got) - set(ref))
    sdiff = sorted(k for k in set(ref) & set(got) if ref[k] != got[k])

    print(f"基线 {len(ref)} 项 / 产物 {len(got)} 项")
    print(f"缺 {len(miss)}  多 {len(extra)}  同名不同大小 {len(sdiff)}")
    if miss:
        print("--- 缺 ---")
        for k in miss:
            print(f"  {ref[k]:>10}  {k}")
    if extra:
        print("--- 多 ---")
        for k in extra:
            print(f"  {got[k]:>10}  {k}")
    if sdiff:
        print("--- 同名不同大小 ---")
        for k in sdiff:
            print(f"  官方 {ref[k]:>10}  我们 {got[k]:>10}  {k}")

    # ---- 第二段：plugins 只按文件名比（官方是 plugins/<分类>/x.dll，hxvlc 是 plugins/x.dll 平铺）----
    def by_name(d):
        out = {}
        for k, v in d.items():
            if k.startswith("plugins/"):
                out[os.path.basename(k)] = v
        return out
    rn, gn = by_name(ref), by_name(got)
    mn = sorted(set(rn) - set(gn))
    en = sorted(set(gn) - set(rn))
    sn = sorted(k for k in set(rn) & set(gn) if rn[k] != gn[k])
    print("")
    print(f"=== plugins 按文件名对比：官方 {len(rn)} 个 / 我们 {len(gn)} 个 ===")
    print(f"缺 {len(mn)}  多 {len(en)}  同名不同大小 {len(sn)}")
    if mn:
        print("--- 缺（官方有我们没有）---")
        for k in mn:
            print(f"  {rn[k]:>10}  {k}")
    if en:
        print("--- 多（我们有官方没有）---")
        for k in en:
            print(f"  {gn[k]:>10}  {k}")
    if sn:
        print("--- 同名不同大小 ---")
        for k in sn:
            print(f"  官方 {rn[k]:>10}  我们 {gn[k]:>10}  {k}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
