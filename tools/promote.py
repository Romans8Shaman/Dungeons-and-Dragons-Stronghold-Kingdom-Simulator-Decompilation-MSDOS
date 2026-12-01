#!/usr/bin/env python3
"""promote.py RUN.jsonl : copy PASS functions (DIFF=0, ok>0) from src/auto to src/c/<flatseg>/,
compile to build/c/, write analysis/verified.tsv (name, trials ok, coverage, ret, sha256 of C)
and build/manifest_pass.txt (overlay functions only; resident ones listed separately)."""
import json,sys,os,shutil,hashlib,subprocess
sys.path.insert(0,os.path.dirname(__file__))
ROOT='/workspace/stronghold_ks'
OV=json.load(open(ROOT+'/analysis/overlays.json')); ovsegs={o['flatseg'] for o in OV['overlays']}
rows=[];man=[];res=[]
for l in open(sys.argv[1]):
    try: j=json.loads(l); r=json.loads(j['r'])
    except Exception: continue
    if j.get('stage')!='test' or r['res']['DIFF']!=0 or r['res']['ok']==0: continue
    n=j['name']; sg=n[2:6]; src=ROOT+'/src/auto/%s.c'%n
    dd=ROOT+'/src/c/'+sg; os.makedirs(dd,exist_ok=True); os.makedirs(ROOT+'/build/c',exist_ok=True)
    shutil.copy(src,dd+'/%s.c'%n); obj=ROOT+'/build/c/%s.obj'%n
    subprocess.run([ROOT+'/tools/cc.sh',dd+'/%s.c'%n,obj],check=True,capture_output=True)
    h=hashlib.sha256(open(src,'rb').read()).hexdigest()[:16]
    rows.append('%s\t%d\t%s\t%s\t%s'%(n,r['res']['ok'],r['cov'],r.get('narrowed') or '',h))
    (man if int(sg,16) in ovsegs else res).append('%s %s'%(n,obj))
open(ROOT+'/analysis/verified.tsv','w').write('# name\ttrials_ok\tcov%\tret_narrowed\tc_sha256_16\n'+'\n'.join(sorted(rows))+'\n')
open(ROOT+'/build/manifest_pass.txt','w').write('\n'.join(sorted(man))+'\n')
open(ROOT+'/analysis/verified_resident.txt','w').write('\n'.join(sorted(res))+'\n')
print('verified',len(rows),'overlay',len(man),'resident',len(res))
