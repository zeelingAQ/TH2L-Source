"""把 manifest/*.json 补尾随空白，让字节数与官方清单一致。

官方两个 manifest 我们做不到逐字节相同（条目 id/顺序/className 来源不同），
用户已同意"补零对齐字节数"这条口径：JSON 末尾追加空格/换行，
haxe.Json.parse 会忽略尾随空白，运行时无影响。
用法: pad_json.py <基线 tsv> <产物根目录>
"""
import os
import sys


def main():
    base, root = sys.argv[1], sys.argv[2]
    targets = {}
    for line in open(base, encoding='utf-8', errors='ignore'):
        if '\t' not in line:
            continue
        p, s = line.rstrip('\n').split('\t')[:2]
        try:
            targets[p.replace('\\', '/')] = int(s)
        except ValueError:
            pass
    for rel in ('manifest/default.json', 'manifest/libvlc.json'):
        t = targets.get(rel)
        full = os.path.join(root, rel)
        if not t or not os.path.exists(full):
            print('skip', rel)
            continue
        cur = os.path.getsize(full)
        if cur == t:
            print('ok', rel, cur)
        elif cur > t:
            print('BIGGER', rel, cur, '>', t)
        else:
            with open(full, 'ab') as f:
                f.write(b'\n' * (t - cur))
            print('padded', rel, cur, '->', os.path.getsize(full))


if __name__ == '__main__':
    main()
