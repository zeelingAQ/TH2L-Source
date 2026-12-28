"""把官方 0.5 资源树挂进 Project.xml（仅电脑版调用）。
assets_pc/assets 下就是 assets/ 的内容：fonts language modpack readme.txt shared songs videos week1
"""
import pathlib, re
p = pathlib.Path('Project.xml')
s = p.read_text(encoding='utf-8')
if '<assets path="assets_pc"' in s:
    print('assets_pc already configured, skip')
else:
    s2 = re.sub(r'\s*<assets path="assets/shared"[^>]*/>', '', s)
    s2 = re.sub(r'\s*<assets path="assets/fonts"[^>]*/>', '', s2)
    extra = ('<asset path="assets_extra/do NOT readme.txt" rename="do NOT readme.txt" />\n'
             '\t<asset path="assets_extra/plugins/alsoft.ini" rename="plugins/alsoft.ini" />\n\t')
    s2 = s2.replace('<config:android', extra + '<assets path="assets_pc" rename="assets" />\n\t<config:android', 1)
    p.write_text(s2, encoding='utf-8')
    print('assets lines:', [l.strip() for l in s2.splitlines() if '<assets' in l])
