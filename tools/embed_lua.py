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


# 0.5 原版是跑在 FreakEngine 上，存档（TH2L）由引擎侧先初始化好；
# 脚本自己从不调 initSaveData，于是 getDataFromSave('TH2L','sound'/'music'/'language')
# 在 psych 底座上全是 nil：soundvol * .9 会直接算术报错，对话框表也整张为空。
# 这里在脚本最前面补一段预置，语义等同原版引擎的存档初值。
PRELUDE = """-- [TH2L-Android] psych 底座缺少 FreakEngine 的存档初始化，这里补默认值
initSaveData('TH2L')
if getDataFromSave('TH2L', 'language') == nil then setDataFromSave('TH2L', 'language', 'EN') end
if getDataFromSave('TH2L', 'sound') == nil then setDataFromSave('TH2L', 'sound', 1) end
if getDataFromSave('TH2L', 'music') == nil then setDataFromSave('TH2L', 'music', 1) end
if getDataFromSave('TH2L', 'gamepad-rumble') == nil then setDataFromSave('TH2L', 'gamepad-rumble', 0) end
"""



def main() -> None:
    with open(SRC, 'r', encoding='utf-8') as f:
        code = f.read()
    full = PRELUDE + code
    body = escape(full)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('// 由 tools/embed_lua.py 自动生成，勿手改。源文件 0.5-lua/scripts/script_15.lua\n')
        f.write('class EmbeddedLua {\n')
        f.write('\tpublic static var MENU_SCRIPT:String = "%s";\n' % body)
        f.write('}\n')
    print('wrote %s (%d -> %d chars)' % (OUT, len(full), len(body)))


if __name__ == '__main__':
    main()
