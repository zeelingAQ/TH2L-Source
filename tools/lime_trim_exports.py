"""把自编 lime.ndll 的导出表裁成「只剩 refs/lime_exports_official.txt 里那些名字」。

纯标准库实现（CI 上不一定有 pefile），只改导出表三张数组：
  AddressOfFunctions / AddressOfNames / AddressOfNameOrdinals
不搬家、不动代码段，剩余字节留作 slack。

IMAGE_EXPORT_DIRECTORY 字段位置（容易记错，实测过）：
  0x00 Characteristics   0x04 TimeDateStamp  0x08 Major  0x0A Minor
  0x0C Name RVA          0x10 Base           0x14 NumberOfFunctions
  0x18 NumberOfNames     0x1C AddressOfFunctions
  0x20 AddressOfNames    0x24 AddressOfNameOrdinals
"""
import io
import struct
import sys


def parse_pe(buf):
    pe_off = struct.unpack_from('<I', buf, 0x3C)[0]
    assert buf[pe_off:pe_off + 4] == b'PE\0\0', 'not a PE file'
    coff = pe_off + 4
    nsec = struct.unpack_from('<H', buf, coff + 2)[0]
    opt_size = struct.unpack_from('<H', buf, coff + 16)[0]
    opt = coff + 20
    magic = struct.unpack_from('<H', buf, opt)[0]
    dd = opt + (112 if magic == 0x20B else 96)
    exp_rva = struct.unpack_from('<I', buf, dd)[0]
    sec = opt + opt_size
    sections = []
    for i in range(nsec):
        o = sec + 40 * i
        vsz, va, rsz, rptr = struct.unpack_from('<IIII', buf, o + 8)
        sections.append((va, vsz, rptr, rsz))
    return exp_rva, sections


def rva2off(rva, sections):
    for va, vsz, rptr, rsz in sections:
        if va <= rva < va + max(vsz, rsz):
            return rva - va + rptr
    raise ValueError('rva 0x%x not in any section' % rva)


def main(path, keep_file, out):
    keep = {l.strip() for l in io.open(keep_file, encoding='utf-8') if l.strip()}
    buf = bytearray(io.open(path, 'rb').read())
    exp_rva, sections = parse_pe(buf)
    base = rva2off(exp_rva, sections)
    nfun, nnam = struct.unpack_from('<II', buf, base + 0x14)
    a_fun, a_nam, a_ord = struct.unpack_from('<III', buf, base + 0x1C)
    f_off, n_off, o_off = (rva2off(x, sections) for x in (a_fun, a_nam, a_ord))
    names = []
    for i in range(nnam):
        nptr = struct.unpack_from('<I', buf, n_off + 4 * i)[0]
        s = rva2off(nptr, sections)
        end = buf.index(b'\0', s)
        names.append((buf[s:end].decode('latin-1'), nptr, struct.unpack_from('<H', buf, o_off + 2 * i)[0]))
    kept = [t for t in names if t[0] in keep]
    for i, (nm, nptr, o) in enumerate(kept):
        struct.pack_into('<I', buf, f_off + 4 * i, struct.unpack_from('<I', buf, f_off + 4 * o)[0])
        struct.pack_into('<I', buf, n_off + 4 * i, nptr)
        struct.pack_into('<H', buf, o_off + 2 * i, i)
    struct.pack_into('<I', buf, base + 0x10, 1)             # Base
    struct.pack_into('<I', buf, base + 0x14, len(kept))     # NumberOfFunctions
    struct.pack_into('<I', buf, base + 0x18, len(kept))     # NumberOfNames
    io.open(out, 'wb').write(bytes(buf))
    print('kept %d / %d exports -> %s' % (len(kept), len(names), out))
    return 0


if __name__ == '__main__':
    sys.exit(main(*sys.argv[1:4]))
