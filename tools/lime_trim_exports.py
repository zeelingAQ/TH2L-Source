"""把自编 lime.ndll 的导出表裁剪成“只剩官方有的那些名字”，实现导出名集合完全一致。
只改导出表里的三张数组（AddressOfFunctions / AddressOfNames / AddressOfNameOrdinals），
不搬家、不动代码，剩下的字节留作 slack。
"""
import io, struct, sys
import pefile

def official_names(path):
    """refs/lime_exports_official.txt: export names of the official ndll (spec reference only)"""
    return {l.strip() for l in io.open(path, encoding='utf-8') if l.strip()}

def trim(path, keep, out):
    pe = pefile.PE(path)
    d = pe.OPTIONAL_HEADER.DATA_DIRECTORY[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_EXPORT']]
    base = d.VirtualAddress - pe.get_section_by_rva(d.VirtualAddress).VirtualAddress \
        + pe.get_section_by_rva(d.VirtualAddress).PointerToRawData
    nfun, nnam = struct.unpack_from('<II', pe.__data__, base + 0x14)
    a_fun, a_nam, a_ord = struct.unpack_from('<III', pe.__data__, base + 0x1C)
    def rva2off(rva):
        s = pe.get_section_by_rva(rva); return rva - s.VirtualAddress + s.PointerToRawData
    fun_off, nam_off, ord_off = rva2off(a_fun), rva2off(a_nam), rva2off(a_ord)
    names, ords = [], []
    for i in range(nnam):
        nptr = struct.unpack_from('<I', pe.__data__, nam_off + 4*i)[0]
        nm = pe.__data__[rva2off(nptr):].split(b'\0')[0].decode('latin-1')
        o = struct.unpack_from('<H', pe.__data__, ord_off + 2*i)[0]
        names.append((nm, nptr, o))
    kept = [t for t in names if t[0] in keep]
    buf = bytearray(pe.__data__)
    for i, (nm, nptr, o) in enumerate(kept):
        struct.pack_into('<I', buf, fun_off + 4*i, struct.unpack_from('<I', pe.__data__, fun_off + 4*o)[0])
        struct.pack_into('<I', buf, nam_off + 4*i, nptr)
        struct.pack_into('<H', buf, ord_off + 2*i, i)
    struct.pack_into('<I', buf, base + 0x10, 1)              # Base
    struct.pack_into('<I', buf, base + 0x14, len(kept))        # NumberOfFunctions
    struct.pack_into('<I', buf, base + 0x18, len(kept))        # NumberOfNames
    open(out, 'wb').write(bytes(buf))
    print('kept %d / %d exports -> %s' % (len(kept), len(names), out))

if __name__ == '__main__':
    trim(sys.argv[1], official_names(sys.argv[2]), sys.argv[3])
