#!/usr/bin/env python3
"""merge_verified.py TAG RUN.jsonl... : add PASS functions (DIFF=0, ok>0) from auto_one.sh /
manual_one.sh run logs to the verified set WITHOUT dropping earlier verified functions
(promote.py rewrites verified.tsv from one run only). the export, r8+.
 - auto records copy src/auto/<n>.c, manual records copy src/manual/<n>.c, into src/c/<seg>/
 - compiles each to build/c/<n>.obj, rewrites analysis/verified.tsv (6th column = source tag),
   build/manifest_pass.txt and analysis/verified_resident.txt from the full verified set.
Already-verified functions are kept as they are (first verified source wins), unless named in
env MERGE_REPLACE=n1,n2 (a hand-fixed version that replaces a wrong earlier one)."""
import json,sys,os,shutil,hashlib,subprocess
ROOT='/workspace/stronghold_ks'
OV=json.load(open(ROOT+'/analysis/overlays.json')); ovsegs={o['flatseg'] for o in OV['overlays']}
tag=sys.argv[1]
rows={}
for l in open(ROOT+'/analysis/verified.tsv'):
    if l.startswith('#') or not l.strip(): continue
    p=l.rstrip('\n').split('\t')
    while len(p)<6: p.append('r7' if len(p)==5 else '')
    rows[p[0]]=p
added=[]
for f in sys.argv[2:]:
    for l in open(f):
        try: j=json.loads(l); r=json.loads(j['r'])
        except Exception: continue
        if j.get('stage')!='test' or r['res']['DIFF']!=0 or r['res']['ok']==0: continue
        n=j['name']
        if n in rows and n not in os.environ.get('MERGE_REPLACE','').split(','): continue
        manual=j.get('source')=='manual'
        src=ROOT+('/src/manual/%s.c' if manual else '/src/auto/%s.c')%n
        sg=n[2:6]; dd=ROOT+'/src/c/'+sg; os.makedirs(dd,exist_ok=True)
        shutil.copy(src,dd+'/%s.c'%n)
        h=hashlib.sha256(open(src,'rb').read()).hexdigest()[:16]
        rows[n]=[n,str(r['res']['ok']),str(r['cov']),str(r.get('narrowed') or ''),h,tag+('-manual' if manual else '-auto')]
        added.append(n)
os.makedirs(ROOT+'/build/c',exist_ok=True)
man=[];res=[]
for n in sorted(rows):
    obj=ROOT+'/build/c/%s.obj'%n; c=ROOT+'/src/c/%s/%s.c'%(n[2:6],n)
    subprocess.run([ROOT+'/tools/cc.sh',c,obj],check=True,capture_output=True)
    (man if int(n[2:6],16) in ovsegs else res).append('%s %s'%(n,obj))
open(ROOT+'/analysis/verified.tsv','w').write('# name\ttrials_ok\tcov%\tret_narrowed\tc_sha256_16\tsource\n'+'\n'.join('\t'.join(rows[n]) for n in sorted(rows))+'\n')
open(ROOT+'/build/manifest_pass.txt','w').write('\n'.join(man)+'\n')
open(ROOT+'/analysis/verified_resident.txt','w').write('\n'.join(res)+'\n')
print('added',len(added),'verified total',len(rows),'overlay',len(man),'resident',len(res))
