#!/usr/bin/env python3
"""把构建出来的 APK 和官方 0.5 安卓包的结构逐条对齐（assets/assets 内部不参与比较）。

官方参照清单：tools/o05_ref.txt（路径 \t 大小，已剔除 assets/assets/**）。
用法：python3 tools/apk_diff.py dist/TH2L-0.5-Psych.apk
"""
import sys, zipfile

REF = 'tools/o05_ref.txt'


def main() -> None:
    apk = sys.argv[1]
    ref = {}
    with open(REF, encoding='utf-8') as f:
        for line in f:
            line = line.rstrip('\n')
            if not line:
                continue
            size, name = line.split('\t', 1)
            ref[name] = int(size)

    z = zipfile.ZipFile(apk)
    cur = {}
    for i in z.infolist():
        if i.is_dir() or i.filename.startswith('assets/assets/'):
            continue
        cur[i.filename] = i.file_size

    only_ref = sorted(set(ref) - set(cur))
    only_cur = sorted(set(cur) - set(ref))
    diff_size = [(n, ref[n], cur[n]) for n in sorted(set(ref) & set(cur)) if ref[n] != cur[n]]

    print(f'官方参照 {len(ref)} 项 / 本包 {len(cur)} 项')
    print(f'缺 {len(only_ref)} 项，多 {len(only_cur)} 项，同名不同大小 {len(diff_size)} 项')

    if only_ref:
        print('\n-- 本包缺少 --')
        for n in only_ref:
            print(f'  {ref[n]/1024:10.1f}K  {n}')
    if only_cur:
        print('\n-- 本包多出 --')
        for n in only_cur:
            print(f'  {cur[n]/1024:10.1f}K  {n}')
    if diff_size:
        print('\n-- 同名但大小不同 --')
        for n, a, b in diff_size:
            print(f'  官方 {a:>9}  本包 {b:>9}   {n}')


if __name__ == '__main__':
    main()
