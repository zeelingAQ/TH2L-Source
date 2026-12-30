#!/usr/bin/env python3
"""真空桩判据 v2：把“运行时辅助 callee”从“有真实 callee”里剔掉。
空桩 = 我方 callee 全在运行时辅助集 AND（官方有业务 callee OR 官方 body >1200）
并加尺寸门 我方 ≤320 且 官方 ≥500。
用法: python tools/stubtrue2.py <ours.exe> <official.exe> <out.tsv>
"""
import sys, json, collections, bisect
sys.path.insert(0,'/home/user/src/tools')
from instrpat import load
from capstone import *; from capstone.x86 import *
RT_PKG=('hx.','cpp.','neko.','_std.','std.','Reflect','Type','Std','Math','String','Array','Sys','Date','ValueType','Dynamic','Xml','StringBuf','StringTools','EReg','Lambda','Int32','UInt','Int64','Float32','Single','Bool','Void','Iterator','Iterable','haxe.')
def callsets(exe):
    buf,secs,ranges,starts,best=load(exe)
    md=Cs(CS_ARCH_X86,CS_MODE_64); md.detail=True
    tr=[x for x in secs if x[0]=='.text'][0]
    out={}; hist=collections.Counter(); ordn=collections.Counter()
    for fn in sorted(best):
        va,fr=best[fn]; i=bisect.bisect_left(starts,fn); s,e=ranges[i]; cs=set()
        for x in md.disasm(buf[tr[3]+(s-tr[1]):tr[3]+(e-tr[1])],s):
            if x.mnemonic=='call' and x.operands and x.operands[0].type==X86_OP_IMM: cs.add(x.operands[0].imm)
        k0=(fr[0],fr[1]); idx=ordn[k0]; ordn[k0]+=1
        out[(fr[0],fr[1],idx)]=(e-s,cs,fn)
        for t in cs: hist[t]+=1
    n=max(len(out),1); helpers={t for t,c in hist.items() if c>0.25*n}
    return out,helpers,best
def main():
    ours,off,outp=sys.argv[1],sys.argv[2],sys.argv[3]
    mo,mh,_=callsets(ours); oo,oh,obest=callsets(off)
    def biz(cs,best):
        r=[]
        for t in cs:
            if t in best:
                c=best[t][1][0]
                if not c.startswith(RT_PKG): r.append((c,best[t][1][1]))
        return r
    rows=[]
    for k,(sz,cs,_) in mo.items():
        if k not in oo: continue
        osz,ocs,_=oo[k]
        if sz<=320 and osz>=500:
            ours_biz=biz(cs,obest)
            if ours_biz: continue
            off_biz=biz(ocs,obest)
            if off_biz or osz>1200:
                rows.append((k[0],k[1],osz,sz,len(off_biz)))
    rows.sort()
    with open(outp,'w') as f:
        f.write('class\tmethod\tofficial_b\tours_b\tofficial_biz_callees\n')
        for r in rows: f.write('%s\t%s\t%d\t%d\t%d\n'%r)
    tot_o=sum(r[2] for r in rows); tot_m=sum(r[3] for r in rows)
    print('真空桩v2 %d 法 / 官方 %d B / 我方 %d B / 净欠 %d B'%(len(rows),tot_o,tot_m,tot_o-tot_m))
    l3=set(l.strip().split('\t')[0] for l in open('/tmp/cls52.tsv') if l.strip() and not l.startswith('class'))
    inner=[r for r in rows if r[0] in l3]; outer=[r for r in rows if r[0] not in l3]
    print('  L3 内 %d 法 %d B / 类外 %d 法 %d B'%(len(inner),sum(r[2] for r in inner),len(outer),sum(r[2] for r in outer)))
    c=collections.Counter(); b=collections.Counter()
    for cl,*_ in rows: pass
    for cl,m,o,mm,n in outer: c[cl]+=1; b[cl]+=o
    for cl,v in b.most_common(10): print('   类外 %7d B %3d 法 %s'%(v,c[cl],cl))
if __name__=='__main__': main()
