#!/usr/bin/env python3
"""把 0.5 exe 复原出的 Lua 脚本编成 Haxe 字符串常量。

产出两个文件：
  app/EmbeddedLua.hx    —— MENU_SCRIPT（主菜单 script_15 + 存档补丁），MenuPlayState 用
  app/EmbeddedLuaAll.hx —— SONG_SCRIPTS（其余 58 段），PlayState 里按歌曲名分派
"""
import glob
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, '0.5-lua', 'scripts', 'script_15.lua')
OUT = os.path.join(ROOT, 'app', 'EmbeddedLua.hx')
OUT_ALL = os.path.join(ROOT, 'app', 'EmbeddedLuaAll.hx')
# script_01 是 GLSL shader 文本，不是 Lua 逻辑
SKIP = {1, 15}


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


CHUNK = 6000


def chunks(text, size=CHUNK):
    return [text[i:i + size] for i in range(0, len(text), size)]


def haxe_multiline(text, indent='\t'):
    """把长文本编成 StringBuf 分段追加：MSVC 14.29 对单个字符串字面量有 16380 字符上限
    （error C2026: string too big），必须拆成多段 add()，不能拼成一个字面量。"""
    parts = chunks(text)
    lines = ['{', indent + '\tvar b = new StringBuf();']
    for p in parts:
        lines.append(indent + '\tb.add("' + escape(p) + '");')
    lines.append(indent + '\tb.toString();')
    lines.append(indent + '}')
    return ('\n').join(lines)



def main() -> None:
    with open(SRC, 'r', encoding='utf-8') as f:
        code = f.read()
    full = PRELUDE + code
    body = escape(full)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('// 由 tools/embed_lua.py 自动生成，勿手改。源文件 0.5-lua/scripts/script_15.lua\n')
        f.write('class EmbeddedLua {\n')
        f.write('\tpublic static var MENU_SCRIPT:String = %s;\n' % haxe_multiline(full))
        f.write('}\n')
    print('wrote %s (%d -> %d chars)' % (OUT, len(full), len(body)))

    names, parts = [], []
    for path in sorted(glob.glob(os.path.join(ROOT, '0.5-lua', 'scripts', 'script_*.lua'))):
        base = os.path.basename(path)
        num = int(base.split('_')[1].split('.')[0])
        if num in SKIP:
            continue
        text = open(path, encoding='utf-8', errors='replace').read()
        if len(text.strip()) < 64:
            continue
        key = base[:-4]
        names.append(key)
        parts.append('\t\tm.set("' + key + '", ' + haxe_multiline(text) + ');')
    with open(OUT_ALL, 'w', encoding='utf-8') as f:
        f.write('// 由 tools/embed_lua.py 自动生成，勿手改。来源 0.5-lua/scripts（官方 0.5 exe 复原）\n')
        f.write('class EmbeddedLuaAll {\n')
        f.write('\tpublic static var SONG_NAMES:Array<String> = [' + ', '.join('"%s"' % n for n in names) + '];\n')
        f.write('\tpublic static var SONG_SCRIPTS:Map<String, String> = {\n')
        f.write('\t\tvar m = new Map<String, String>();\n')
        f.write('\n'.join(parts))
        f.write('\n\t\tm;\n\t};\n}\n')
    print('wrote %s (%d scripts, %d bytes)' % (OUT_ALL, len(names), os.path.getsize(OUT_ALL)))


if __name__ == '__main__':
    main()
