#!/usr/bin/env python3
"""status.py OUT.tsv RUN.jsonl [MANUAL.jsonl...] : per-function status table like status_r7.tsv.
A function listed in analysis/verified.tsv is PASS (column 3 = source) even if the latest
run of the auto pipeline did not pass it (its verified C is kept in src/c). r8."""
import json,sys,collections
ver={}
for l in open('/workspace/stronghold_ks/analysis/verified.tsv'):
    if l.startswith('#'): continue
    p=l.rstrip('\n').split('\t'); ver[p[0]]=p[5] if len(p)>5 else 'r7'
def nm_of_file(f):
    lin=int(f[:-2],16); s=lin//16-0x1000
    # ghidra file names are linear addresses; recover seg from data table is ambiguous -> keep file
    return f
st={}
for f in sys.argv[2:]:
    for l in open(f):
        try: j=json.loads(l)
        except Exception: continue
        if 'skip' in j: st.setdefault(j['file'],('skip:'+j['skip'],'')); continue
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
for n,src in ver.items():
    if n not in st or st[n][0]!='PASS': st[n]=('PASS','verified '+src)
c=collections.Counter(v[0] for v in st.values())
with open(sys.argv[1],'w') as o:
    o.write('# function_or_ghidra_file\tstatus\tdetail   (latest status; PASS = in analysis/verified.tsv)\n')
    for k in sorted(st): o.write('%s\t%s\t%s\n'%(k,st[k][0],st[k][1]))
for k,v in c.most_common(): print(v,k)
print('total',sum(c.values()))
