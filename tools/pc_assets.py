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
    # 顺序是硬要求：官方 manifest 里同一路径出现两次时，**embed 那份带 "1" 后缀**
    # （hxp.StringTools.getFlatName 用全局 usedFlatNames，后处理的同 flatName 会 +1）。
    # 官方三条 entry 的顺序实测是：path(1270) -> className(1851) -> path(1978)，
    # 也就是 assets_pc 先挂、embed 后挂。挂反了我们会得到无后缀的 _txt，
    # 而官方是 _txt1，115 个 asset 类名全对不上（base3 实测）。
    embed = '<assets path="assets_embed" rename="assets" embed="true" />\n\t'
    lua = '<assets path="assets_lua" rename="assets" />\n\t'
    s2 = s2.replace('<config:android',
        extra + '<assets path="assets_pc" rename="assets" />\n\t' + embed + lua + '<config:android', 1)
    p.write_text(s2, encoding='utf-8')
    print('assets lines:', [l.strip() for l in s2.splitlines() if '<assets' in l])
