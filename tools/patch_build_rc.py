"""把 res/version.rc 挂进 lime 生成的 Build.xml，让 hxcpp 用 rc.exe 编成 .res 再链进 exe。

hxcpp 的链路（hxcpp 4.3.2 源码实证）：
  File.isResource()      -> 名字以 .rc 结尾就算资源文件
  Compiler.mRcExe        -> Build.xml 的 <compiler rcexe="rc.exe">，msvc-toolchain.xml 里已默认给好
  Compiler.mRcExt        -> .res（中间产物后缀）
所以只需要把 .rc 塞进 Build.xml 的文件组即可，不需要动工具链。

用法: python tools/patch_build_rc.py <Build.xml> [res/version.rc]
"""
import io
import sys


def main(build_xml, rc="res/version.rc"):
    s = io.open(build_xml, encoding="utf-8", errors="replace").read()
    if "res/version.rc" in s:
        print("Build.xml: already has %s" % rc)
        return 0
    if '<compiler id="exe"' not in s and "rcexe" not in s:
        print("WARN: rcexe not found in Build.xml, rc may not be compiled")

    anchor = '<files id="haxe">'
    if anchor not in s:
        # 退一步：找任意 <files id=...> 组，插进第一个
        i = s.find('<files id="')
        if i < 0:
            print("ERROR: no <files> group in Build.xml")
            return 1
        anchor = s[i:i + s[i:].find(">") + 1]

    s = s.replace(anchor, anchor + '\n   <file name="%s" />' % rc, 1)
    io.open(build_xml, "w", encoding="utf-8").write(s)
    print("Build.xml: attached %s" % rc)
    return 0


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
