"""把自编 VLC 运行库装进 lime 产物目录，并按官方 plugins 文件名白名单裁剪。"""
import os
import shutil
import sys
import zipfile

OUT = 'bin/windows/bin'
ZIP = '_vlc.zip'
EXTRACT = 'vlc-src'


def log(*a):
    print(*a, flush=True)


def main():
    if not os.path.isdir(OUT):
        log('no out dir, skip')
        return 0
    if not os.path.isfile(ZIP) or os.path.getsize(ZIP) == 0:
        log('no vlc zip, keep hxvlc')
        return 0

    if os.path.isdir(EXTRACT):
        shutil.rmtree(EXTRACT, ignore_errors=True)
    with zipfile.ZipFile(ZIP) as z:
        z.extractall(EXTRACT)

    src_plugins = None
    for dp, dn, fn in os.walk(EXTRACT):
        if os.path.basename(dp) == 'plugins' and dp.count(os.sep) <= 2:
            src_plugins = dp
            break
    if not src_plugins:
        log('plugins not found in zip')
        return 1
    src_root = os.path.dirname(src_plugins)
    log('vlc src root:', src_root, 'plugins:', src_plugins)

    dst_plugins = os.path.join(OUT, 'plugins')
    shutil.rmtree(dst_plugins, ignore_errors=True)
    shutil.copytree(src_plugins, dst_plugins)

    for name in ('libvlc.dll', 'libvlccore.dll', 'vlc-cache-gen.exe'):
        s = os.path.join(src_root, name)
        if os.path.isfile(s):
            shutil.copy2(s, os.path.join(OUT, name))
            log('copied', name, os.path.getsize(s))

    # 官方基线里的 plugins 文件名白名单
    allow = set()
    with open('refs/pc05_nonasset.txt', encoding='utf-8', errors='ignore') as f:
        for line in f:
            p = line.split('\t')[0].strip().replace('\\', '/')
            if p.startswith('plugins/') and (p.count('/') >= 2 or os.path.basename(p) == 'alsoft.ini'):
                allow.add(os.path.basename(p))
    log('official plugin filenames:', len(allow))

    keep = drop = 0
    for dp, dn, fn in os.walk(dst_plugins):
        for f in fn:
            if f in allow or f == 'plugins.dat':
                keep += 1
            else:
                os.remove(os.path.join(dp, f))
                drop += 1
    log('kept:', keep, 'dropped:', drop)
    total = sum(len(fn) for _, _, fn in os.walk(dst_plugins))
    log('plugins files now:', total)
    return 0


if __name__ == '__main__':
    sys.exit(main())
