"""让静态链进来的第三方库把 C API 导出，跟官方 lime.ndll 的导出表对齐。

官方 ndll 里除 lime 自己的 lime_*/hlp_hl_* 之外，还导出：
  SDL_*   1072 个（SDL2，宏是 DLL_EXPORT）
  cairo_*  329 个（cairo，宏是 CAIRO_COMPILATION）
  al*        9 个 SOFT 扩展（openal-soft，AL_API 默认 dllimport/空，需显式改 dllexport）
每个库的开关宏名都不一样，所以逐个打到它自己的 files 组里。
"""
import io, sys

Targets = [
    # (文件, 锚点, 追加内容)
    ('Build.xml',
     '<compilerflag value="-I${NATIVE_TOOLKIT_PATH}/sdl/include/" />',
     '<compilerflag value="-DSDL_BUILD_LIBRARY" />'),
    ('lib/sdl-files.xml',
     '<compilerflag value="-DHAVE_LIBC" />',
     '<compilerflag value="-DDLL_EXPORT" />'),
    ('lib/cairo-files.xml',
     '<compilerflag value="-DNDEBUG" unless="debug" />',
     '<compilerflag value="-DCAIRO_COMPILATION" />'),
    ('lib/openal-files.xml',
     '<compilerflag value="-DAL_ALEXT_PROTOTYPES" />',
     '<compilerflag value="-DAL_API=__declspec(dllexport)" />\n'
     '        <compilerflag value="-DALC_API=__declspec(dllexport)" />'),
]


def patch(path, anchor, addition):
    s = io.open(path, encoding='utf-8').read()
    key = addition.strip().split('\n')[0].strip()
    if key in s:
        print('%s: already patched' % path)
        return True
    if anchor not in s:
        print('%s: ERROR anchor not found' % path)
        return False
    s = s.replace(anchor, anchor + '\n        ' + addition, 1)
    io.open(path, 'w', encoding='utf-8').write(s)
    print('%s: patched %s' % (path, key))
    return True


def main(d):
    ok = True
    for rel, anchor, addition in Targets:
        ok = patch(d + '/' + rel, anchor, addition) and ok
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1]))
