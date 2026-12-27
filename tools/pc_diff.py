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
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
