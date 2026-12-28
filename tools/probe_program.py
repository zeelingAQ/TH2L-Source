"""程序部分结构探针：把仍有差异的 PE 文件逐项解剖，输出到 probe.txt。
只看结构（节表 / 导入 / 导出 / 资源），不看时间戳，方便一轮一轮追。
用法: python tools/probe_program.py <产物目录> <输出文件>
"""
import sys, os, json, re

try:
    import pefile
except Exception as e:
    print("no pefile:", e)
    sys.exit(0)


def sect(pe):
    out = []
    for s in pe.sections:
        n = s.Name.rstrip(b'\x00').decode('ascii', 'ignore')
        out.append((n, s.Misc_VirtualSize, s.SizeOfRawData))
    return out


def info(path):
    d = {'size': os.path.getsize(path)}
    pe = pefile.PE(path, fast_load=True)
    d['linker'] = "%d.%d" % (pe.OPTIONAL_HEADER.MajorLinkerVersion, pe.OPTIONAL_HEADER.MinorLinkerVersion)
    d['image'] = hex(pe.OPTIONAL_HEADER.SizeOfImage)
    d['sections'] = sect(pe)
    pe.parse_data_directories(directories=[0, 1, 2])
    try:
        d['exports'] = len(pe.DIRECTORY_ENTRY_EXPORT.symbols)
        d['export_names'] = sorted(e.name.decode('ascii', 'ignore') for e in pe.DIRECTORY_ENTRY_EXPORT.symbols if e.name)
    except Exception:
        d['exports'] = 0
        d['export_names'] = []
    try:
        d['imports'] = {e.dll.decode('ascii', 'ignore').upper(): len(e.imports) for e in pe.DIRECTORY_ENTRY_IMPORT}
    except Exception:
        d['imports'] = {}
    try:
        res = []
        for t in pe.DIRECTORY_ENTRY_RESOURCE.entries:
            for i in t.directory.entries:
                nm = i.id if i.id is not None else str(i.name)
                for l in i.directory.entries:
                    res.append((t.id, nm, l.id, l.data.struct.Size))
        d['res_count'] = len(res)
        d['res_total'] = sum(r[3] for r in res)
        d['res'] = res
    except Exception:
        d['res_count'] = 0
        d['res_total'] = 0
        d['res'] = []
    return d


def manifest_stats(path):
    """用 Haxe Serializer 解析器精确数条目：带 path 的 / 只带 className 的"""
    try:
        sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
        import hxp
        ps, cs = hxp.assets(hxp.parse(path))
        return {'size': os.path.getsize(path), 'paths': len(ps), 'classname': len(cs),
                'sum_size': sum(v for v in ps.values() if isinstance(v, int))}
    except Exception as e:
        return {'size': os.path.getsize(path), 'paths': -1, 'classname': -1, 'err': str(e)}


def main():
    out_dir = sys.argv[1] if len(sys.argv) > 1 else 'bin/windows/bin'
    out_file = sys.argv[2] if len(sys.argv) > 2 else 'probe.txt'
    lines = []
    targets = []
    for root, _, files in os.walk(out_dir):
        for f in files:
            if f.lower().endswith(('.dll', '.ndll', '.exe')):
                targets.append(os.path.join(root, f))
    targets.sort()
    for p in targets:
        rel = os.path.relpath(p, out_dir).replace('\\', '/')
        try:
            d = info(p)
        except Exception as e:
            lines.append("%s ERR %s" % (rel, e))
            continue
        lines.append("== %s size=%d linker=%s image=%s exports=%d res=%d/%d" % (
            rel, d['size'], d['linker'], d['image'], d['exports'], d['res_count'], d['res_total']))
        lines.append("   sect: " + " ".join("%s=%d/%d" % (n, v, r) for n, v, r in d['sections']))
        if d['imports']:
            lines.append("   imp: " + " ".join("%s(%d)" % (k, v) for k, v in sorted(d['imports'].items())))
    mdir = os.path.join(out_dir, 'manifest')
    if os.path.isdir(mdir):
        for m in sorted(os.listdir(mdir)):
            try:
                st = manifest_stats(os.path.join(mdir, m))
                lines.append("== manifest/%s size=%d paths=%d classname=%d sum=%s %s" % (
                    m, st['size'], st['paths'], st['classname'], st.get('sum_size'), st.get('err', '')))
            except Exception as e:
                lines.append("== manifest/%s ERR %s" % (m, e))
    open(out_file, 'w', encoding='utf-8').write("\n".join(lines) + "\n")
    print("probe ->", out_file, len(lines), "lines")


if __name__ == '__main__':
    main()
