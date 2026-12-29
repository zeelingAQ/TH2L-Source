#!/usr/bin/env python3
# exe 层验收：拿官方 exe 里的全限定名清单（refs/exe_names_official.txt）当"源码形状"基准，
# 比对我们自己编的 FreakEngine.exe。字节一致在原理上不可达（hxcpp 中间码 + MSVC 优化不可复现），
# 所以 exe 这一维的验收口径定为：名字集合覆盖率 + 节表/导入表/资源表/链接器版本。
import sys, subprocess, collections

def names_of(exe):
    out = subprocess.run(['strings','-a',exe],capture_output=True,text=True,errors='ignore').stdout
    return set(l.strip('\x00').strip() for l in out.split('\n'))

def main():
    if len(sys.argv) < 3:
        print("用法: verify_exe_names.py <我方 exe> <官方名字清单>"); return 1
    exe, ref = sys.argv[1], sys.argv[2]
    want = [l.strip() for l in open(ref, encoding='utf-8') if l.strip()]
    have = names_of(exe)
    miss = [n for n in want if n not in have]
    print(f"官方名字 {len(want)} 条 / 我方命中 {len(want)-len(miss)} 条 / 覆盖率 {100*(len(want)-len(miss))/len(want):.2f}%")
    by = collections.Counter(n.split('.')[0] for n in miss)
    print("缺失按顶层包:", ', '.join(f"{k}={v}" for k,v in by.most_common(20)))
    tot = collections.Counter(n.split('.')[0] for n in want)
    print("覆盖率按包(最低 10 个):")
    row=[]
    for k,c in tot.items():
        m=by.get(k,0); row.append((k, c, c-m, (c-m)/c))
    for k,c,ok,r in sorted(row,key=lambda x:x[3])[:10]:
        print(f"  {k:16s} {ok}/{c} = {r*100:.1f}%")
    return 0

sys.exit(main())
