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
    # lime 的 <asset> 只能作为 <assets> 的子元素；顶层 <asset> 会被 XML 解析器直接忽略。
    # targetPath = rename（空字符串也算"有 rename"），所以 rename="" 就能把
    # assets_extra/do NOT readme.txt 抬成根级 key "do NOT readme.txt"，
    # assets_extra/plugins/alsoft.ini 抬成 "plugins/alsoft.ini"，与官方 manifest 逐字符一致。
    extra = '<assets path="assets_extra" rename="" />\n\t'
    # 官方把这 6 个目录以 embed 形式挂牌（manifest 里只有 id/className/size，没有 path），
    # 它们合计约 1.2MB；必须 embed 才能让条目形态与官方一致，字体不能 embed（16.7MB 会炸 exe）。
    embed = '<assets path="assets_embed" rename="assets" embed="true" />\n\t'
    s2 = s2.replace('<config:android', extra + embed + '<assets path="assets_pc" rename="assets" />\n\t<config:android', 1)
    p.write_text(s2, encoding='utf-8')
    print('assets lines:', [l.strip() for l in s2.splitlines() if '<assets' in l])
