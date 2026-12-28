import sys,os,zipfile,pathlib
def pick():
    cands=[pathlib.Path(os.path.expanduser('~'))/'haxelib'/'hxvlc'/'2,4,0']
    if len(sys.argv)>1: cands.insert(0, pathlib.Path(sys.argv[1]))
    for c in cands:
        if (c/'project'/'vlc').is_dir(): return c.resolve()
    raise SystemExit('hxvlc dir not found: '+' | '.join(str(c) for c in cands))
V=pick()
print('hxvlc dir:', V)
ver=V/'project/vlc/include/vlc/libvlc_version.h'
if ver.exists():
    for l in ver.read_text(encoding='utf-8',errors='replace').splitlines():
        if 'VERSION_REVISION' in l and 'define' in l: print('hxvlc vlc version:', l.strip())
lib=V/'project/vlc/lib/Windows'; pl=V/'project/vlc/plugins/Windows'
# lib 目录只换 dll，保留 hxvlc 自带的 libvlc.lib / libvlccore.lib（链接用的导入库，VLC zip 里没有）
if lib.exists():
    for f in lib.glob('*.dll'): f.unlink()
if pl.exists():
    import shutil; shutil.rmtree(pl)
z=zipfile.ZipFile('vlc3021.zip')
lib.mkdir(parents=True,exist_ok=True); pl.mkdir(parents=True,exist_ok=True)
for i in z.infolist():
    n=i.filename
    if n.endswith('/'): continue
    if n.startswith('lib/Windows/'):
        tgt=lib/n[len('lib/Windows/'):]
    elif n.startswith('plugins/'):
        tgt=pl/n[len('plugins/'):]
    else: continue
    tgt.parent.mkdir(parents=True,exist_ok=True)
    tgt.write_bytes(z.read(n))
print('lib after:', sorted(os.listdir(lib)))
n=sum(1 for dp,dn,fn in os.walk(pl) for f in fn if f.endswith('.dll'))
print('plugins dll:', n, 'cat dirs:', len([x for x in os.listdir(pl) if (pl/x).is_dir()]))
inc=V/'include.xml'
src=inc.read_text(encoding='utf-8',errors='replace')
# 注意：这个 lime 版本的 include 不支持逗号分隔多模式（写了逗号会静默匹配 0 个），必须一模式一行
add=['<assets path="project/vlc/lib/Windows/libvlc.dll" rename="libvlc.dll" library="libvlc" />',
     '<assets path="project/vlc/lib/Windows/libvlccore.dll" rename="libvlccore.dll" library="libvlc" />']
for d in sorted([x for x in pl.iterdir() if x.is_dir()]):
    add.append('<assets path="project/vlc/plugins/Windows/%s" rename="plugins/%s" include="*.dll" library="libvlc" />'%(d.name,d.name))
    if any(f.endswith('.jar') for f in os.listdir(d)):
        add.append('<assets path="project/vlc/plugins/Windows/%s" rename="plugins/%s" include="*.jar" library="libvlc" />'%(d.name,d.name))
for f in ['plugins.dat','alsoft.ini']:
    if (pl/f).exists():
        add.append('<assets path="project/vlc/plugins/Windows/%s" rename="plugins/%s" library="libvlc" />'%(f,f))
print('generated assets lines:', len(add))
out=[];done=False
for l in src.splitlines():
    if 'project/vlc/lib/Windows' in l and not done:
        out.extend(add);done=True;continue
    if 'project/vlc/plugins/Windows' in l: continue
    out.append(l)
inc.write_text('\n'.join(out)+'\n',encoding='utf-8')
print('include.xml vlc assets:', sum(1 for l in out if 'project/vlc' in l))
