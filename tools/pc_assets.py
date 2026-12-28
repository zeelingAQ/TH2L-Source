"""把官方 0.5 资源树挂进 Project.xml（仅电脑版调用）。

assets_pc 下直接是 fonts / language / modpack / ... （没有多一层 assets/），
配 <assets path="assets_pc" rename="assets">，lime 生成 manifest 的路径才会是
assets/xxx，和官方 manifest 一致。

官方 manifest 里另有 147 个资产带 className（说明它们在官方包里是被**嵌入** exe 的：
modpack 的 128 个脚本/事件/关卡、assets/embed/images 的 17 个 UI 图、两个字体），
清单在 tools/embed_list.json。这里给它们逐个加 <asset embed="true"/>，
lime 就会在 manifest 里写出对应的 className 条目。
"""
import json
import pathlib
import re

p = pathlib.Path('Project.xml')
s = p.read_text(encoding='utf-8')

if '<assets path="assets_pc"' in s:
    print('assets_pc already configured, skip')
else:
    s = re.sub(r'\s*<assets path="assets/shared"[^>]*/>', '', s)
    s = re.sub(r'\s*<assets path="assets/fonts"[^>]*/>', '', s)

    embeds = []
    lst = pathlib.Path('tools/embed_list.json')
    if lst.exists():
        embeds = json.loads(lst.read_text(encoding='utf-8'))

    block = ['<assets path="assets_pc" rename="assets">']
    for rel in embeds:
        block.append('\t\t<asset path="%s" embed="true" />' % rel)
    block.append('\t</assets>')
    block = '\n'.join(block)

    s = s.replace('<config:android', block + '\n\t<config:android', 1)
    p.write_text(s, encoding='utf-8')
    print('assets lines:', [l.strip() for l in s.splitlines() if '<assets' in l])
    print('嵌入声明条数:', len(embeds))
