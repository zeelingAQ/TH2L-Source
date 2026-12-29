"""生成 bin/windows/bin/manifest/libvlc.json，规则与官方发行包实测一致：
条目 = libvlc.dll + libvlccore.dll + plugins/** 下所有 .dll/.jar（不含 alsoft.ini、plugins.dat）
排序 = 路径按字符序，但 '_' 排在字母之后（等价把 '_' 映射到 '{' 再比较）
序列化 = 仿 Haxe Serializer：字符串首次出现写 y<len>:，重复写 R<idx>；对象/数组不入缓存；
        id 取 path 本身；尾部固定 "rootPath":"../","version":2,"libraryArgs":[],"libraryType":null
"""
import json, os, sys

def ser(entries):
    cache = {}
    out = []
    def S(s):
        if s in cache:
            out.append('R%d' % cache[s]); return
        cache[s] = len(cache)
        out.append('y%d:%s' % (len(s), s))
    out.append('a')
    for d in entries:
        out.append('o')
        for k, v in d.items():
            S(k)
            if isinstance(v, str): S(v)
            elif isinstance(v, bool): out.append('t' if v else 'f')
            elif isinstance(v, int):
                out.append('z' if v == 0 else 'i%d' % v)
            elif v is None: out.append('n')
            else: raise TypeError(repr(v))
        out.append('g')
    out.append('h')
    return ''.join(out)

def key(p): return p.replace('_', '{')

def collect(root):
    items = []
    for f in ('libvlc.dll', 'libvlccore.dll'):
        p = os.path.join(root, f)
        if os.path.exists(p): items.append((f, os.path.getsize(p)))
    pdir = os.path.join(root, 'plugins')
    for dp, ds, fs in os.walk(pdir):
        for x in fs:
            if x.endswith(('.dll', '.jar')):
                full = os.path.join(dp, x)
                rel = os.path.relpath(full, root).replace('\\', '/')
                items.append((rel, os.path.getsize(full)))
    items.sort(key=lambda t: key(t[0]))
    return items

def main(root):
    items = collect(root)
    ents = []
    for path, size in items:
        url = path.replace('/', '%2F')
        ents.append({'path': url, 'size': size, 'type': 'BINARY', 'id': url})
    s = json.dumps({'name': None, 'assets': ser(ents)}, separators=(',', ':'), ensure_ascii=False)
    # 只砍掉 json.dumps 末尾的 '}'，还要保留 assets 字符串自己的收尾引号；
    # 原来写成 s[:-2] 会把那个引号也砍掉，产出 gh, 而不是 gh", —— JSON 直接非法
    s = s[:-1] + ',"rootPath":"../","version":2,"libraryArgs":[],"libraryType":null}'
    out = os.path.join(root, 'manifest', 'libvlc.json')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8', newline='') as f: f.write(s)
    print('libvlc.json: %d entries, %d bytes -> %s' % (len(ents), len(s.encode()), out))
    return out

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'bin/windows/bin')
