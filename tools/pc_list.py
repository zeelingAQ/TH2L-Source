#!/usr/bin/env python3
"""列出 PC 产物里除 assets/ 外的所有文件（路径\tsize），供比对与留档。

用法：python3 tools/pc_list.py bin/windows
"""
import os
import sys


def main() -> int:
    root = sys.argv[1] if len(sys.argv) > 1 else "bin/windows"
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except Exception:
        pass
    rows = []
    for dp, _dn, fs in os.walk(root):
        for f in fs:
            full = os.path.join(dp, f)
            rel = os.path.relpath(full, root).replace("\\", "/")
            if rel.startswith("assets/"):
                continue
            rows.append((rel, os.path.getsize(full)))
    with open("pc_actual.txt", "w", encoding="utf-8") as out:
        for rel, size in rows:
            out.write(f"{rel}\t{size}\n")
    print(f"产物 {len(rows)} 项 -> pc_actual.txt")
    for rel, size in rows[:40]:
        print(f"  {size:>10}  {rel}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
