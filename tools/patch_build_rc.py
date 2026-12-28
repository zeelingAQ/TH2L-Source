"""把 res/version.rc 挂进 lime 生成的 Build.xml，让 hxcpp 用 rc.exe 编成 .res 再链进 exe。

hxcpp 的链路（hxcpp 4.3.2 源码实证）：
  File.isResource()      -> 名字以 .rc 结尾就算资源文件
  Compiler.mRcExe        -> Build.xml 的 <compiler rcexe="...">
  Compiler.mRcExt        -> .res（中间产物后缀）

注意 hxcpp 4.3.2 的 tools/hxcpp/BuildTool.hx:895 有个 bug：
    case "rcexe" : c.mRcExe = substitute((el.att.name));
取的是属性**名**而不是值，所以 mRcExe 实际等于字符串 "rcexe"，
最后执行的就是一个叫 rcexe 的命令。CI 里把 rc.exe 复制成 rcexe.exe 放进 PATH 当垫片绕过去。

用法: python tools/patch_build_rc.py <Build.xml> [res/version.rc]
"""
import io
import re
import sys

RCEXE_ATTR = 'rcexe="rc.exe"'


def main(build_xml, rc="res/version.rc"):
    s = io.open(build_xml, encoding="utf-8", errors="replace").read()
    changed = False

    if RCEXE_ATTR not in s:
        # 兼容 <compiler id="exe"> / <compiler id='exe'> / 属性顺序不同 / 自闭合
        pat = re.compile(r'<compiler(?=[^>]*\bid\s*=\s*[\'"]exe[\'"])', re.S)
        s2 = pat.sub('<compiler ' + RCEXE_ATTR, s, count=1)
        if s2 == s:
            ids = re.findall(r'<compiler[^>]*>', s)[:8]
            print("WARN: <compiler id=\"exe\"> 没找到，rc 不会参与链接")
            print("DBG: Build.xml 里的 compiler 元素: %s" % ids)
        else:
            s = s2
            changed = True
            print("Build.xml: attached %s" % RCEXE_ATTR)

    if rc not in s:
        anchor = '<files id="haxe">'
        if anchor not in s:
            i = s.find('<files id="')
            if i < 0:
                print("ERROR: Build.xml 里没有任何 <files> 组")
                return 1
            anchor = s[i:i + s[i:].find(">") + 1]
        s = s.replace(anchor, anchor + '\n   <file name="%s" />' % rc, 1)
        changed = True
        print("Build.xml: attached %s" % rc)

    if changed:
        io.open(build_xml, "w", encoding="utf-8").write(s)
    else:
        print("Build.xml: already patched")
    return 0


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
