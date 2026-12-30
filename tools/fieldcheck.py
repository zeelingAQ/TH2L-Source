#!/usr/bin/env python3
"""本地字段存在性检查：挡住 "Class has no field XXX" 这类编译错，不用等 CI。

用法:
  python tools/fieldcheck.py [--libs /home/user/hxlibs/src] src app

原理(刻意宽松，宁漏不误报):
  1. 把 haxelib 源码树里的每个 .hx 按路径解析成 FQN，抽出「声明过的成员名」+ extends 父类
  2. 扫目标目录的 .hx，按 import 把 `Alias.field` / `Class.field` 的左侧解析成 FQN
  3. 只在「类文件存在」时判定；成员不在本类也不在祖先链上 → 报 UNKNOWN_FIELD
  4. Haxe 标准库(Sys/Std/String/Array...)不在索引里，自动跳过
"""
import os, re, sys, argparse

CLASS_RE = re.compile(r'^\s*(?:@:[\w.]+(?:\([^)]*\))?\s*)*(?:private\s+|public\s+|extern\s+|final\s+|abstract\s+|@:[\w.]+\s+)*'
                      r'(?:class|interface|enum|typedef|abstract)\s+(\w+)'
                      r'(?:\s*<[^>{]*>)?'
                      r'(?:\s+extends\s+([\w.]+))?', re.M)
PKG_RE = re.compile(r'^\s*package\s+([\w.]+)\s*;', re.M)
MEMBER_RE = re.compile(r'^\s*(?:@[\w.]+(?:\([^)]*\))?\s+)*'
                       r'(?:public\s+|private\s+|static\s+|inline\s+|override\s+|dynamic\s+|final\s+|extern\s+|macro\s+)*'
                       r'(?:var|function|final)\s+(\w+)', re.M)
ENUM_CTOR_RE = re.compile(r'^\s*([A-Z]\w*)\s*[;,(]', re.M)
IMPORT_RE = re.compile(r'^\s*import\s+([\w.]+)(?:\s+as\s+(\w+))?\s*;', re.M)


class Klass:
    __slots__ = ('fqn', 'path', 'members', 'parent')

    def __init__(self, fqn, path):
        self.fqn, self.path = fqn, path
        self.members, self.parent = set(), None


def index_lib(root):
    idx = {}
    for d, _, fs in os.walk(root):
        for f in fs:
            if not f.endswith('.hx'):
                continue
            p = os.path.join(d, f)
            try:
                t = open(p, encoding='utf-8', errors='replace').read()
            except OSError:
                continue
            m = PKG_RE.search(t)
            pkg = m.group(1) if m else ''
            base = f[:-3]
            if base in ('_std',):
                continue
            fqn = (pkg + '.' + base) if pkg else base
            k = Klass(fqn, p)
            k.members = set(MEMBER_RE.findall(t))
            # 同文件内的嵌套类型(abstract/typedef/enum/class)也算可访问成员，避免 FlxText.FlxTextAlign 这类误报
            k.members |= set(re.findall(r'^\s*(?:private\s+|extern\s+)?(?:abstract|typedef|enum|class|interface)\s+(\w+)', t, re.M))
            cm = CLASS_RE.search(t)
            if cm:
                if cm.group(2):
                    k.parent = cm.group(2)
                if re.search(r'\benum\s+' + re.escape(cm.group(1)), t):
                    k.members |= set(ENUM_CTOR_RE.findall(t))
            idx.setdefault(fqn, k)
    return idx


def resolve(idx, k, seen=None):
    seen = seen or set()
    acc = set(k.members)
    p = k.parent
    while p and p not in seen:
        seen.add(p)
        # 父类名可能是短名或全名
        cand = idx.get(p) or next((v for kk, v in idx.items() if kk.endswith('.' + p) or kk == p), None)
        if not cand:
            return acc, p  # 父类没索引到，返回未解部分
        acc |= cand.members
        p = cand.parent
    return acc, None


def check_file(path, idx):
    t = open(path, encoding='utf-8', errors='replace').read()
    # 去掉 import/package 行与块注释，保留行号，避免把 import 语句当字段访问
    lines = t.split('\n')
    lines = ['' if re.match(r'^\s*(?:import|using|package)\b', ln) else ln for ln in lines]
    body = re.sub(r'/\*.*?\*/', lambda m: '\n' * m.group(0).count('\n'), '\n'.join(lines), flags=re.S)
    imports = {}
    for fq, alias in IMPORT_RE.findall(t):
        imports[alias or fq.rsplit('.', 1)[-1]] = fq
    # 本文件定义的类名也算
    m = CLASS_RE.search(t)
    pkg = PKG_RE.search(t)
    if m:
        pkgname = pkg.group(1) if pkg else ''
        self_fqn = (pkgname + '.' + m.group(1)) if pkgname else m.group(1)
        imports.setdefault(m.group(1), self_fqn)
    bad = []
    for mm in re.finditer(r'\b([A-Z][A-Za-z0-9_]*)\.([A-Za-z_][A-Za-z0-9_]*)\b', body):
        cls, fld = mm.group(1), mm.group(2)
        fq = imports.get(cls, cls)
        k = idx.get(fq)
        if k is None:          # 标准库/未索引 → 跳过
            continue
        names, unresolved = resolve(idx, k)
        if fld in names or (fq + '.' + fld) in idx:
            continue
        if unresolved:
            continue           # 祖先链断了，不敢判
        line = body.count('\n', 0, mm.start()) + 1
        bad.append((line, cls, fld, fq))
    return bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--libs', default='/home/user/hxlibs/src')
    ap.add_argument('dirs', nargs='+')
    a = ap.parse_args()
    idx = index_lib(a.libs)
    print('索引类数', len(idx))
    total = 0
    for d in a.dirs:
        for r, _, fs in os.walk(d):
            for f in fs:
                if not f.endswith('.hx'):
                    continue
                p = os.path.join(r, f)
                for line, cls, fld, fq in check_file(p, idx):
                    print('UNKNOWN_FIELD %s:%d  %s.%s  (%s)' % (p, line, cls, fld, fq))
                    total += 1
    print('可疑字段引用', total)
    return 1 if total else 0


if __name__ == '__main__':
    sys.exit(main())
