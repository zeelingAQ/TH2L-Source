"""让静态链进来的第三方库把 C API 导出，跟官方 lime.ndll 的导出表对齐。

官方 ndll 里除 lime 自己的 lime_*/hlp_hl_* 之外，还导出：
  SDL_*   1072 个（SDL2，宏是 DLL_EXPORT）
  cairo_*  329 个（cairo，宏是 CAIRO_COMPILATION）
  al*        9 个 SOFT 扩展（openal-soft，AL_API 默认 dllimport/空，需显式改 dllexport）
每个库的开关宏名都不一样，所以逐个打到它自己的 files 组里。
"""
import io, os, sys

Targets = [
    # (文件, 锚点, 追加内容)
    ('Build.xml',
     '<compilerflag value="-I${NATIVE_TOOLKIT_PATH}/sdl/include/" />',
     '<compilerflag value="-DSDL_BUILD_LIBRARY" />'),
    ('lib/sdl-files.xml',
     '<compilerflag value="-DHAVE_LIBC" />',
     '<compilerflag value="-DDLL_EXPORT" />'),
    # cairo 只有在没定义 CAIRO_WIN32_STATIC_BUILD 时才把 _cairo_export 定成 dllexport，
    # 所以这里必须把那条 flag 换掉，追加无效（上一轮就是这么白跑的）。
    ('lib/cairo-files.xml',
     '<compilerflag value="-DCAIRO_WIN32_STATIC_BUILD" if="windows" />',
     '!<compilerflag value="-DCAIRO_COMPILATION" if="windows" />'),
    ('lib/openal-files.xml',
     '<compilerflag value="-DAL_ALEXT_PROTOTYPES" />',
     '<compilerflag value="-DAL_API=__declspec(dllexport)" />\n'
     '        <compilerflag value="-DALC_API=__declspec(dllexport)" />'),
]


def patch(path, anchor, addition):
    if not os.path.exists(path):
        # lime 8.x 起 lib/sdl-files.xml、cairo-files.xml 这些清单文件已经不存在了
        # （文件清单内联进 Build.xml），缺文件就跳过，不能让整步失败
        print('%s: missing, skip' % path)
        return True
    if addition.startswith('!'):
        addition = addition[1:]
        return patch_replace(path, anchor, addition)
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


def patch_replace(path, anchor, addition):
    if not os.path.exists(path):
        print('%s: missing, skip (replace)' % path)
        return True
    s = io.open(path, encoding='utf-8').read()
    if anchor not in s:
        print('%s: ERROR anchor not found (replace)' % path)
        return False
    if addition.strip() in s:
        print('%s: already patched (replace)' % path)
        return True
    s = s.replace(anchor, addition, 1)
    io.open(path, 'w', encoding='utf-8').write(s)
    print('%s: replaced %s -> %s' % (path, anchor, addition))
    return True


def main(d):
    ok = True
    for rel, anchor, addition in Targets:
        ok = patch(d + '/' + rel, anchor, addition) and ok
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main(sys.argv[1]))
