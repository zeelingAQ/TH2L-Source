#!/usr/bin/env python3
"""PE VA -> 文件偏移读取 + hxcpp 名字串解析（[4B len][8B ptr]"..."）。

用法:
  python peva.py names <exe> <va|asmfile> ...     # 给 asm 文件则批量解所有 lea 目标
  python peva.py read <exe> <va> <len>            # 打印 hex+ascii
"""
import struct, sys, re


class PE:
    def __init__(self, path):
        self.d = open(path, 'rb').read()
        pe = struct.unpack_from('<I', self.d, 0x3c)[0]
        assert self.d[pe:pe + 4] == b'PE\0\0'
        nsec = struct.unpack_from('<H', self.d, pe + 6)[0]
        optsz = struct.unpack_from('<H', self.d, pe + 20)[0]
        self.base = struct.unpack_from('<Q', self.d, pe + 24 + 24)[0]
        self.secs = []
        so = pe + 24 + optsz
        for i in range(nsec):
            o = so + i * 40
            name = self.d[o:o + 8].rstrip(b'\0').decode(errors='replace')
            vsz, va, rsz, ro = struct.unpack_from('<IIII', self.d, o + 8)
            self.secs.append((name, self.base + va, vsz, ro, rsz))

    def off(self, va):
        for name, sva, vsz, ro, rsz in self.secs:
            if sva <= va < sva + max(vsz, rsz):
                return ro + (va - sva)
        return None

    def rd(self, va, n):
        o = self.off(va)
        return self.d[o:o + n] if o is not None else b''

    def name_at(self, va):
        b = self.rd(va, 12)
        if len(b) < 12:
            return None
        ln = struct.unpack_from('<I', b, 0)[0]
        ptr = struct.unpack_from('<Q', b, 4)[0]
        if ln > 64:
            return None
        s = self.rd(ptr, ln)
        if len(s) == ln and all(32 <= c < 127 or c == 9 for c in s):
            return s.decode()
        return None


def main():
    cmd, exe = sys.argv[1], sys.argv[2]
    pe = PE(exe)
    if cmd == 'names':
        for arg in sys.argv[3:]:
            if arg.startswith('0x') or arg.isdigit():
                va = int(arg, 16) if arg.startswith('0x') else int(arg)
                print(hex(va), repr(pe.name_at(va)))
            else:
                seen = {}
                for l in open(arg):
                    m = re.search(r'lea\s+0x[0-9a-f]+\(%rip\),%\w+\s+#\s+(0x[0-9a-f]+)', l)
                    if m:
                        va = int(m.group(1), 16)
                        if va not in seen:
                            seen[va] = pe.name_at(va)
                for va in sorted(seen):
                    if seen[va]:
                        print(hex(va), repr(seen[va]))
    elif cmd == 'read':
        va = int(sys.argv[3], 16)
        n = int(sys.argv[4])
        b = pe.rd(va, n)
        print(b.hex())
        print(''.join(chr(c) if 32 <= c < 127 else '.' for c in b))


if __name__ == '__main__':
    main()
