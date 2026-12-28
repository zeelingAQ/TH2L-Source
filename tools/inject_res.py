"""把图标与 VERSIONINFO 作为真正的 PE 资源写进 exe —— 不依赖 rc.exe / hxcpp 的 rc 链路。

背景：hxcpp 4.3.2 的 .rc 链路走不通（Build.xml 里根本没有 <compiler id="exe">，
没有 mRcExe 时 hxcpp 把 .rc 当 excluded file 跳过，日志里那行 " - xxx.rc" 就是排除标记），
所以重跑 hxcpp 得到的 ApplicationMain.exe 里始终没有 RT_VERSION。

本脚本自己做三件事：
  1. 解析 res/app.ico -> RT_ICON 1..N + RT_GROUP_ICON("IDI_ICON1")，与官方条目数/名/语言一致
  2. 按 VS_VERSIONINFO 规范生成 RT_VERSION（内容取自 tools/versioninfo.json，字节布局与官方一致）
  3. 重建整个 .rsrc 节：目录树 + 字符串表 + data entry + 数据，节移到文件末尾并重算 PE 头

用法:
  python tools/inject_res.py <exe> [--ico res/app.ico] [--versioninfo tools/versioninfo.json]
"""
import json
import struct
import sys

RT_ICON = 3
RT_GROUP_ICON = 14
RT_VERSION = 16
ICON_LANG = 1033     # 官方 RT_ICON / RT_GROUP_ICON 是 1033（0x0409）
VER_LANG = 2057      # 官方 RT_VERSION 是 2057（0x0809 en-GB）
GROUP_NAME = "IDI_ICON1"

SECTION_ALIGN = 0x1000
FILE_ALIGN = 0x200


# ---------------------------------------------------------------- ico
def parse_ico(path):
    b = open(path, "rb").read()
    _, typ, count = struct.unpack_from("<HHH", b, 0)
    assert typ == 1, "not an ICO"
    out = []
    for i in range(count):
        w, h, cc, rsv, planes, bits, nbytes, off = struct.unpack_from("<BBBBHHII", b, 6 + 16 * i)
        out.append((w, h, cc, rsv, planes, bits, nbytes, b[off:off + nbytes]))
    return out


def make_group_icon(images):
    buf = struct.pack("<HHH", 0, 1, len(images))
    for idx, (w, h, cc, rsv, planes, bits, nbytes, data) in enumerate(images, start=1):
        buf += struct.pack("<BBBBHHIH", w, h, cc, rsv, planes, bits, len(data), idx)
    return buf


# ------------------------------------------------------- VS_VERSIONINFO
def _pad4(b):
    return b + b"\x00" * ((4 - len(b) % 4) % 4)


def _block(key, value=b"", wtype=1, value_length=None, children=b""):
    # 块内 value 起点相对本块起点 4 对齐；wLength 不含尾随的块间填充
    k = key.encode("utf-16le") + b"\x00\x00"
    vstart = (6 + len(k) + 3) // 4 * 4
    body = k + b"\x00" * (vstart - 6 - len(k)) + value + children
    if value_length is None:
        value_length = len(value) // 2
    return _pad4(struct.pack("<HHH", 6 + len(body), value_length, wtype) + body)


def build_versioninfo(info):
    ffi = struct.pack(
        "<13I",
        0xFEEF04BD, 0x00010000,
        info["fileversion_ms"], info["fileversion_ls"],
        info["productversion_ms"], info["productversion_ls"],
        info["fileflags_mask"], info["fileflags"],
        info["fileos"], info["filetype"], info["filesubtype"],
        0, 0,
    )
    strs = b"".join(_block(k, (info["strings"][k] + "\x00").encode("utf-16le"), 1)
                    for k in sorted(info["strings"]))
    lang_cp = _block(info["lang_codepage"], b"", 1, 0, strs)
    sfi = _block("StringFileInfo", b"", 1, 0, lang_cp)
    trans = struct.pack("<HH", info["translation"][0], info["translation"][1])
    vfi = _block("VarFileInfo", b"", 1, 0, _block("Translation", trans, 0, len(trans)))
    return _block("VS_VERSION_INFO", ffi, 0, len(ffi), sfi + vfi)


# ------------------------------------------------------- 资源树
class Node(object):
    __slots__ = ("id", "name", "children", "data")

    def __init__(self, rid=None, name=None):
        self.id = rid
        self.name = name
        self.children = []
        self.data = None


def _sort_key(node):
    # PE 规范：NumberOfNamedEntries 在前，字符串名条目必须排在数字 id 条目之前
    if node.name is not None:
        return (0, 0, node.name.lower())
    return (1, node.id, "")


def build_tree(entries):
    by_type = {}
    for typ, name, lang, data in entries:
        t = by_type.get(typ)
        if t is None:
            t = Node(typ)
            by_type[typ] = t
        nm = None
        for c in t.children:
            if (c.name is None and c.id == name) or (c.name is not None and c.name == name):
                nm = c
                break
        if nm is None:
            nm = Node(name) if isinstance(name, int) else Node(None, name)
            t.children.append(nm)
        leaf = Node(lang)
        leaf.data = data
        nm.children.append(leaf)
    return list(by_type.values())


def serialize_resources(tree, base_rva):
    dirs, leaves = [], []

    def walk(n, d):
        if n.children:
            n.children.sort(key=_sort_key)
            dirs.append(n)
            for c in n.children:
                walk(c, d + 1)
        else:
            leaves.append(n)

    # 资源树只有一个 root 目录，它的 entries 才是各个 type；
    # 直接把 type 节点当根会导致每个 type 都被写成独立目录头
    root = Node(0)
    root.children = tree
    walk(root, 0)

    dir_off, cur = {}, 0
    for n in dirs:
        dir_off[id(n)] = cur
        cur += 16 + 8 * len(n.children)
    dir_total = cur

    strs = b""
    str_off = {}
    for n in dirs:
        for c in n.children:
            if c.name is not None:
                strs += b"\x00" * ((4 - len(strs) % 4) % 4)
                str_off[id(c)] = dir_total + len(strs)
                # 资源目录里的名字是"WORD 字符数 + UTF-16"，不是 null 结尾
                raw = c.name.encode("utf-16le")
                strs += struct.pack("<H", len(raw) // 2) + raw

    de_off, de = {}, dir_total + len(strs)
    for lf in leaves:
        de_off[id(lf)] = de
        de += 16

    data_off, cur_d = {}, de
    for lf in leaves:
        cur_d += (4 - cur_d % 4) % 4
        data_off[id(lf)] = cur_d
        cur_d += len(lf.data)
    total = cur_d

    out = bytearray(total)

    for n in dirs:
        off = dir_off[id(n)]
        named = sum(1 for c in n.children if c.name is not None)
        struct.pack_into("<IIHHHH", out, off, 0, 0, 0, 0, named, len(n.children) - named)
        for i, c in enumerate(n.children):
            eoff = off + 16 + 8 * i
            ident = str_off[id(c)] | 0x80000000 if c.name is not None else c.id
            target = dir_off[id(c)] | 0x80000000 if c.children else de_off[id(c)]
            struct.pack_into("<II", out, eoff, ident, target)

    out[dir_total:dir_total + len(strs)] = strs

    for lf in leaves:
        struct.pack_into("<IIII", out, de_off[id(lf)], base_rva + data_off[id(lf)], len(lf.data), 0, 0)
        out[data_off[id(lf)]:data_off[id(lf)] + len(lf.data)] = lf.data

    return bytes(out)


# ------------------------------------------------------- PE
def get_sections(data):
    pe_off = struct.unpack_from("<I", data, 0x3C)[0]
    nsec = struct.unpack_from("<H", data, pe_off + 6)[0]
    opt_size = struct.unpack_from("<H", data, pe_off + 20)[0]
    opt = pe_off + 24
    sec_tab = opt + opt_size
    secs = []
    for i in range(nsec):
        o = sec_tab + 40 * i
        secs.append({
            "hdr_off": o,
            "name": data[o:o + 8].rstrip(b"\x00").decode("latin1"),
            "vsize": struct.unpack_from("<I", data, o + 8)[0],
            "va": struct.unpack_from("<I", data, o + 12)[0],
            "rawsize": struct.unpack_from("<I", data, o + 16)[0],
            "rawptr": struct.unpack_from("<I", data, o + 20)[0],
        })
    return pe_off, opt, sec_tab, secs


def main(exe, ico="res/app.ico", vinfo="tools/versioninfo.json"):
    data = bytearray(open(exe, "rb").read())
    images = parse_ico(ico)
    print("ico: %d images, %d B payload" % (len(images), sum(len(i[7]) for i in images)))

    entries = [(RT_ICON, i, ICON_LANG, img[7]) for i, img in enumerate(images, start=1)]
    grp = make_group_icon(images)
    print("RT_GROUP_ICON: %d B" % len(grp))
    entries.append((RT_GROUP_ICON, GROUP_NAME, ICON_LANG, grp))

    info = json.load(open(vinfo, encoding="utf-8"))
    vi = build_versioninfo(info)
    print("RT_VERSION: %d B" % len(vi))
    entries.append((RT_VERSION, 1, VER_LANG, vi))

    pe_off, opt, sec_tab, secs = get_sections(data)
    rsrc = [s for s in secs if s["name"] == ".rsrc"][0]

    max_end = max(s["va"] + max(s["vsize"], s["rawsize"]) for s in secs)
    new_va = (max_end + SECTION_ALIGN - 1) // SECTION_ALIGN * SECTION_ALIGN

    blob = serialize_resources(build_tree(entries), new_va)
    print("new .rsrc: %d B, VA 0x%X (was 0x%X)" % (len(blob), new_va, rsrc["va"]))

    if len(data) % FILE_ALIGN:
        data += b"\x00" * (FILE_ALIGN - len(data) % FILE_ALIGN)
    rawptr = len(data)
    data += blob
    if len(data) % FILE_ALIGN:
        data += b"\x00" * (FILE_ALIGN - len(data) % FILE_ALIGN)

    others = [s for s in secs if s["name"] != ".rsrc"]
    newsec = dict(rsrc, va=new_va, vsize=len(blob), rawptr=rawptr,
                  rawsize=(len(blob) + FILE_ALIGN - 1) // FILE_ALIGN * FILE_ALIGN)
    ordered = others + [newsec]
    for i, s in enumerate(ordered):
        o = sec_tab + 40 * i
        # 节表顺序变了（.rsrc 挪到最后），名字必须一起重写，否则名字和节数据错位
        struct.pack_into("<8s", data, o, s["name"].encode("latin1").ljust(8, b"\x00"))
        struct.pack_into("<I", data, o + 8, s["vsize"])
        struct.pack_into("<I", data, o + 12, s["va"])
        struct.pack_into("<I", data, o + 16, s["rawsize"])
        struct.pack_into("<I", data, o + 20, s["rawptr"])

    # PE32+ 的 DataDirectory 从 optional header 起 112 开始（PE32 是 96），
    # 索引 2 = 资源表，所以是 opt + 112 + 2*8
    dd = opt + 112 + 2 * 8
    struct.pack_into("<II", data, dd, new_va, len(blob))
    img_end = max(s["va"] + max(s["vsize"], s["rawsize"]) for s in ordered)
    struct.pack_into("<I", data, opt + 56,
                     (img_end + SECTION_ALIGN - 1) // SECTION_ALIGN * SECTION_ALIGN)

    open(exe, "wb").write(data)
    print("wrote %s, %d B" % (exe, len(data)))
    return 0


if __name__ == "__main__":
    a = sys.argv[1:]
    if not a:
        print(__doc__)
        sys.exit(1)
    exe = a[0]
    ico, vinfo_ = "res/app.ico", "tools/versioninfo.json"
    for i, x in enumerate(a):
        if x == "--ico":
            ico = a[i + 1]
        if x == "--versioninfo":
            vinfo_ = a[i + 1]
    sys.exit(main(exe, ico, vinfo_))
