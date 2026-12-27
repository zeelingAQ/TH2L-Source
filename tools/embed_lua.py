#!/usr/bin/env python3
"""把 0.5 的主菜单 Lua 脚本编成 Haxe 字符串常量（app/EmbeddedLua.hx）。

Android 上 psych 读不到包内的 .lua 文件，只能内嵌成字符串交给 FunkinLua。
Haxe 双引号字符串里要转义 \\ " $，换行写成 \\n，其它字节原样保留。
"""
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, '0.5-lua', 'scripts', 'script_15.lua')
OUT = os.path.join(ROOT, 'app', 'EmbeddedLua.hx')


def escape(text: str) -> str:
    out = []
    for ch in text:
        if ch == '\\':
            out.append('\\\\')
        elif ch == '"':
            out.append('\\"')
        elif ch == '$':
            out.append('$$')
        elif ch == '\r':
            continue
        elif ch == '\n':
            out.append('\\n')
        else:
            out.append(ch)
    return ''.join(out)


def main() -> None:
    with open(SRC, 'r', encoding='utf-8') as f:
        code = f.read()
    body = escape(code)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('// 由 tools/embed_lua.py 自动生成，勿手改。源文件 0.5-lua/scripts/script_15.lua\n')
        f.write('class EmbeddedLua {\n')
        f.write('\tpublic static var MENU_SCRIPT:String = "%s";\n' % body)
        f.write('}\n')
    print('wrote %s (%d -> %d chars)' % (OUT, len(code), len(body)))


if __name__ == '__main__':
    main()
