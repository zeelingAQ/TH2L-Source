import sys, json, collections, bisect
sys.path.insert(0,'/home/user/src/tools')
from instrpat import load
from capstone import *; from capstone.x86 import *
HELP=0.25
def callsets(exe):
    buf,secs,ranges,starts,best=load(exe)
    md=Cs(CS_ARCH_X86,CS_MODE_64); md.detail=True
    tr=[x for x in secs if x[0]=='.text'][0]
    out={}; hist=collections.Counter(); ordn=collections.Counter()
    for fn in sorted(best):
        va,fr=best[fn]; i=bisect.bisect_left(starts,fn); s,e=ranges[i]
        cs=set()
        for x in md.disasm(buf[tr[3]+(s-tr[1]):tr[3]+(e-tr[1])],s):
            if x.mnemonic=='call' and x.operands and x.operands[0].type==X86_OP_IMM: cs.add(x.operands[0].imm)
        k0=(fr[0],fr[1]); idx=ordn[k0]; ordn[k0]+=1
        out[(fr[0],fr[1],idx)]=(e-s,cs)
        for t in cs: hist[t]+=1
    n=max(len(out),1); return out,{t for t,c in hist.items() if c>HELP*n}
mo,mh=callsets('/tmp/run7/bin/windows/bin/FreakEngine.exe')
oo,oh=callsets('/home/user/official_exe/FreakEngine.exe')
rows=json.load(open('/tmp/reest7.json'))['rows']
l3=set(l.strip().split('\t')[0] for l in open('/tmp/cls52.tsv') if l.strip() and not l.startswith('class'))
def summarize(name, clss):
    real=[]; pseudo=[]; miss=[]
    for c in clss:
        for k,(osz,ocs) in oo.items():
            if k[0]!=c: continue
            if k in mo:
                msz,mcs=mo[k]
                if msz<=320 and osz>=500 and not (mcs-mh): real.append((c,k[1],osz,msz))
                elif msz<=320 and osz>=500: real.append((c,k[1],osz,msz))   # 有真实 callee 但体量小 → 也算真欠
            else: miss.append((c,k[1],osz))
    print('%s: 真空桩 %d 法 / 官方 %d B ；缺方法 %d 法 / 官方 %d B'%(name,len(real),sum(x[2] for x in real),len(miss),sum(x[2] for x in miss)))
    return real,miss
l3cls=[r['cls'] for r in rows if r['cls'] in l3]
ext=[r['cls'] for r in rows if r['bo'] and r['bm'] and r['cls'] not in l3 and r['stubn']]
r1,m1=summarize('L3-51',l3cls)
r2,m2=summarize('类外空桩55',ext)
allreal=r1+r2
allreal.sort(key=lambda t:-t[2])
print('\n真空桩 top20:')
for c,m,o,mm in allreal[:20]: print('   %6d 官方 / %4d 我方  %-42s %s'%(o,mm,c[:42],m))
print('\nInputController 逐方法:')
for k,(osz,ocs) in sorted(oo.items()):
    if k[0]!='editor.controllers.InputController': continue
    msz,mcs=mo.get(k,(0,set()))
    print('   %-24s 官方 %5d / 我方 %4d'%(k[1],osz,msz))
with open('/home/user/src/refs/欠账_真空桩.tsv','w') as f:
    f.write('class\tmethod\tofficial_b\tours_b\n')
    for c,m,o,mm in allreal: f.write('%s\t%s\t%d\t%d\n'%(c,m,o,mm))
print('\n写出 refs/欠账_真空桩.tsv 行数', len(allreal))
