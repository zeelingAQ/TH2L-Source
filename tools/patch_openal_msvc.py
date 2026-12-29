"""lime 8.x 自带的 libopenal 在 MSVC 2022（19.4x）上会撞 C2169。

common/math_defs.h 里自己写了一份 copysignf / log2f / cbrtf 的兜底实现
（`#ifndef HAVE_COPYSIGNF` 包着）。新版 MSVC 把 copysignf 当内建函数，
再定义一次就报 `error C2169: 'copysignf': intrinsic function, cannot be defined`。

这些兜底只在"平台没有这几个函数"时才需要，MSVC 一直都有，
所以给每段加一个 `&& !defined(_MSC_VER)`，让 MSVC 走 CRT 的版本。
"""
import io
import os
import sys

NAMES = ['COPYSIGNF', 'LOG2F', 'CBRTF']


def main(d):
    p = os.path.join(d, 'lib', 'openal', 'common', 'math_defs.h')
    if not os.path.exists(p):
        print('math_defs.h: 不存在，跳过')
        return 0
    s = io.open(p, encoding='utf-8', errors='replace').read()
    changed = 0
    for n in NAMES:
        old = '#ifndef HAVE_' + n
        new = '#if !defined(HAVE_%s) && !defined(_MSC_VER)' % n
        if new in s:
            continue
        if old in s:
            s = s.replace(old, new, 1)
            changed += 1
    if changed:
        io.open(p, 'w', encoding='utf-8', newline='').write(s)
    print('math_defs.h: patched %d guard(s)' % changed)
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else '.'))
