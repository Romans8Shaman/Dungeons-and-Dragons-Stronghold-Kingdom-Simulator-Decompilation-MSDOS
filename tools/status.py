#!/usr/bin/env python3
"""status.py OUT.tsv RUN.jsonl [MANUAL.jsonl...] : per-function status table like status_r7.tsv.
A function listed in analysis/verified.tsv is PASS (column 3 = source) even if the latest
run of the auto pipeline did not pass it (its verified C is kept in src/c). r8.
analysis/deep_suspects.txt (difftest --deep value differences) tags PASS rows DEEP-SUSPECT and
the careful count leaves them out (r15)."""
import json,sys,collections
ver={}
for l in open('/workspace/stronghold_ks/analysis/verified.tsv'):
    if l.startswith('#'): continue
    p=l.rstrip('\n').split('\t'); ver[p[0]]=p[5] if len(p)>5 else 'r7'
F2N={}
for l in open('/workspace/stronghold_ks/ghidra_out/data_v3.tsv'):
    p=l.rstrip('\n').split('\t')
    if p[0]=='F':
        sg,of=p[1].split(':'); F2N['%08x.c'%int(p[2],16)]='x_%04x_%s'%(int(sg,16)-0x1000,of)
def nm_of_file(f): return F2N.get(f,f)
st={}
for f in sys.argv[2:]:
    for l in open(f):
        try: j=json.loads(l)
        except Exception: continue
        if 'skip' in j: st.setdefault(nm_of_file(j['file']),('skip:'+j['skip'],'')); continue
        n=j['name']
        if j['stage']=='compile': st[n]=('compile',j.get('err','').replace('\n',' | ')[:100]); continue
        try: r=json.loads(j['r'])
        except Exception: st[n]=('crash',''); continue
        d='ok=%d diff=%d budget=%d cov=%s'%(r['res']['ok'],r['res']['DIFF'],r['res']['budget'],r['cov'])
        if r['res']['DIFF']==0 and r['res']['ok']>0: s='PASS'
        elif r['res']['DIFF']==0: s='noOK'
        else: s='DIFF'
        if n in st and st[n][0]=='PASS': continue
        st[n]=(s,d)
SUS=set(l.split()[0] for l in open('/workspace/stronghold_ks/analysis/deep_suspects.txt') if l.strip() and not l.startswith('#'))
for n,src in ver.items():
    if n not in st or st[n][0]!='PASS': st[n]=('PASS','verified '+src)
    if n in SUS: st[n]=('PASS',st[n][1]+' DEEP-SUSPECT')
# a run PASS that is not in verified.tsv is not counted: demoted (analysis/demoted.tsv) or never merged
DEM=set(l.split('\t')[0] for l in open('/workspace/stronghold_ks/analysis/demoted.tsv') if l.strip() and not l.startswith('#'))
for n in list(st):
    if st[n][0]=='PASS' and n not in ver:
        st[n]=('DEMOTED' if n in DEM else 'PASS-unmerged', st[n][1])
# r16z: difftest-only bucket (passes difftest, not executed by the game test) - not counted
DTO=set(l.split()[0] for l in open('/workspace/stronghold_ks/analysis/difftest_only.txt') if l.strip() and not l.startswith('#'))
for n in ver:
    if n in DTO: st[n]=('DIFFTEST-ONLY',st[n][1])
with open(sys.argv[1],'w') as o:
    o.write('# function_or_ghidra_file\tstatus\tdetail   (latest status; PASS = in analysis/verified.tsv)\n')
    for k in sorted(st): o.write('%s\t%s\t%s\n'%(k,st[k][0],st[k][1]))
c=collections.Counter(v[0] for v in st.values())
for k,v in c.most_common(): print(v,k)
print('total',sum(c.values()))
cnt=[n for n in ver if n not in DTO]
ns=len([n for n in cnt if n in SUS])
print('official verified',len(cnt),'| careful (minus %d deep-suspect)'%ns,len(cnt)-ns,
      '| difftest-only (not game-tested, not counted)',len([n for n in ver if n in DTO]))
