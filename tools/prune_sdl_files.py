"""lime 的 lib/sdl-files.xml 是按它自己钉的那个 SDL 版本列的。
把 lib/sdl 切到更老的 tag（比如 release-2.0.12）后，清单里会引用老版本根本没有的文件
（SDL_hidapi_steamdeck.c 之类），cl 直接 C1083 挂掉。
这里按磁盘上实际存在的文件裁剪清单，只删不补。
"""
import io, os, re, sys

def main(d):
    p = d + '/lib/sdl-files.xml'
    if not os.path.exists(p):
        # lime 8.x 起没有这个清单文件（文件列表内联进 Build.xml），无需裁剪
        print('lib/sdl-files.xml: 不存在，跳过裁剪')
        return 0
    s = io.open(p, encoding='utf-8').read()
    root = d + '/lib/sdl'
    dropped, kept = [], 0
    def repl(m):
        nonlocal kept
        name = m.group(1)
        path = os.path.join(root, name.lstrip('./'))
        if name.startswith('./') or os.path.exists(path):
            kept += 1
            return m.group(0)
        dropped.append(name)
        return ''
    s2 = re.sub(r'[ \t]*<file name="([^"]+)"[^>]*/>\s*\n', repl, s)
    io.open(p, 'w', encoding='utf-8').write(s2)
    print('sdl-files.xml: kept %d, dropped %d missing files' % (kept, len(dropped)))
    for n in dropped[:20]:
        print('  - %s' % n)
    if len(dropped) > 20:
        print('  ... %d more' % (len(dropped) - 20))
    return 0

if __name__ == '__main__':
    sys.exit(main(sys.argv[1]))
