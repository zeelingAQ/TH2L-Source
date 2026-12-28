"""Haxe Serializer 反序列化（只覆盖 manifest 用到的语法），用来精确统计
manifest/default.json 里的资产条目：总数 / 带 path 的 / 只带 className 的，
以及每条 path 的 size，方便和官方逐条比。
"""


class Node:
    __slots__ = ('kind', 'value', 'items')

    def __init__(self, kind, value=None, items=None):
        self.kind = kind
        self.value = value
        self.items = items


def parse(path):
    raw = open(path, 'rb').read()
    if raw[:1] == b'{':          # manifest 外层是普通 JSON，assets 字段才是 Serializer 串
        import json
        outer = json.loads(raw.decode('utf-8', 'replace'))
        return parse_text(outer.get('assets') or '')
    return parse_text(raw.decode('utf-8', 'replace'))


def parse_text(s):
    cache = []
    pos = 0
    n = len(s)

    def read_str():
        nonlocal pos
        if s[pos] == 'y':
            pos += 1
            j = s.index(':', pos)
            ln = int(s[pos:j])
            pos = j + 1
            val = s[pos:pos + ln]
            pos += ln
            cache.append(val)
            return val
        if s[pos] == 'R':
            pos += 1
            j = pos
            while j < n and s[j].isdigit():
                j += 1
            idx = int(s[pos:j])
            pos = j
            return cache[idx]
        raise ValueError('not a string at %d: %r' % (pos, s[pos:pos + 20]))

    def val():
        nonlocal pos
        c = s[pos]
        if c == 'n':
            pos += 1
            return Node('null', None)
        if c == 'z':
            pos += 1
            return Node('int', 0)
        if c == 'i':
            pos += 1
            j = pos
            if j < n and s[j] == '-':
                j += 1
            while j < n and s[j].isdigit():
                j += 1
            v = int(s[pos:j])
            pos = j
            return Node('int', v)
        if c == 'd':
            pos += 1
            j = pos
            while s[j] != 'g':
                j += 1
            v = float(s[pos:j])
            pos = j + 1
            return Node('float', v)
        if c in 'tf':
            pos += 1
            return Node('bool', c == 't')
        if c in 'yR':
            return Node('str', read_str())
        if c == 'a':
            pos += 1
            items = []
            while s[pos] != 'h':
                items.append(val())
            pos += 1
            return Node('array', None, items)
        if c in 'ogc':
            kind = {'o': 'obj', 'g': 'obj', 'c': 'class'}[c]
            cv = None
            if c in 'gc':
                pos += 1
                cv = read_str() if s[pos] in 'yR' else None
            else:
                pos += 1
            obj = {}
            while s[pos] != 'g':
                k = read_str()
                obj[k] = val()
            pos += 1
            return Node(kind, cv, obj)
        raise ValueError('unknown tag %r at %d' % (c, pos))

    return val()


def load(path):
    return parse(path)


def assets(root):
    """返回 (paths, classes)：paths={path:size}，classes=[className...]"""
    node = parse(root) if False else root
    out_p, out_c = {}, []
    if node is None or node.items is None:
        return out_p, out_c
    for it in node.items:
        if it.kind not in ('obj', 'class') or not isinstance(it.items, dict):
            continue
        d = it.items
        p = d.get('path')
        cn = d.get('className')
        if p is not None and p.kind == 'str':
            sz = d.get('size')
            out_p[p.value] = sz.value if sz is not None else None
        if cn is not None and cn.kind == 'str':
            out_c.append(cn.value)
    return out_p, out_c
