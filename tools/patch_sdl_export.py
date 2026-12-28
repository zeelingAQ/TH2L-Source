"""官方 lime.ndll 导出 1072 个 SDL_* 符号：静态链 SDL 且把 API 标成 dllexport。
SDL 2.30.12 的 begin_code.h 判定宏是 DLL_EXPORT（不是 SDL_BUILD_LIBRARY），
所以必须把 -DDLL_EXPORT 加到 lib/sdl-files.xml 的 native-toolkit-sdl 组里，
否则只有 lime 自己的源码头看到 dllexport，SDL 本体仍然不导出。"""
import io, sys

Files = [
    # (路径, 锚点, 要加的 flag)
    ('Build.xml',
     '<compilerflag value="-I${NATIVE_TOOLKIT_PATH}/sdl/include/" />',
     '-DSDL_BUILD_LIBRARY'),
    ('lib/sdl-files.xml',
     '<compilerflag value="-DHAVE_LIBC" />',
     '-DDLL_EXPORT'),
]


def patch(path, anchor, flag):
    s = io.open(path, encoding='utf-8').read()
    if flag in s:
        print('%s: already has %s' % (path, flag))
        return True
    if anchor not in s:
        print('%s: ERROR anchor not found' % path)
        return False
    s = s.replace(anchor, anchor + '\n        <compilerflag value="%s" />' % flag, 1)
    io.open(path, 'w', encoding='utf-8').write(s)
    print('%s: patched %s' % (path, flag))
    return True


def main(d):
    ok = True
    for rel, anchor, flag in Files:
        ok = patch(d + '/' + rel, anchor, flag) and ok
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1]))
