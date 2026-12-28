"""官方 lime.ndll 导出 1072 个 SDL_* 符号：静态链 SDL 且把 API 标成 dllexport。
lime 默认只静态链接不导出，这里给 Build.xml 的 sdl 段加 -DSDL_BUILD_LIBRARY。"""
import io, sys

def main(path):
    s = io.open(path, encoding='utf-8').read()
    if 'SDL_BUILD_LIBRARY' in s:
        print('already patched')
        return 0
    anchor = '<compilerflag value="-I${NATIVE_TOOLKIT_PATH}/sdl/include/" />'
    if anchor not in s:
        print('ERROR: anchor not found')
        return 1
    s = s.replace(anchor, anchor + '\n\t\t\t\t<compilerflag value="-DSDL_BUILD_LIBRARY" />', 1)
    io.open(path, 'w', encoding='utf-8').write(s)
    print('patched SDL_BUILD_LIBRARY')
    return 0

if __name__ == '__main__':
    sys.exit(main(sys.argv[1]))
