#!/usr/bin/env python3
"""demote.py NAME... : take functions OUT of the verified set (r15): a deep-suspect that
could not be fixed. Removes the row from analysis/verified.tsv, moves src/c/<seg>/<n>.c to
src/demoted/<n>.c, drops it from analysis/deep_suspects.txt, and logs to analysis/demoted.tsv.
Then rebuilds the manifests through merge_verified.py (no new runs)."""
import sys,os,shutil,subprocess,datetime
R='/workspace/stronghold_ks'
names=set(sys.argv[1:])
rows=open(R+'/analysis/verified.tsv').read().splitlines()
keep=[r for r in rows if r.startswith('#') or r.split('\t')[0] not in names]
gone=[r for r in rows if not r.startswith('#') and r.split('\t')[0] in names]
open(R+'/analysis/verified.tsv','w').write('\n'.join(keep)+'\n')
os.makedirs(R+'/src/demoted',exist_ok=True)
with open(R+'/analysis/demoted.tsv','a') as log:
    for r in gone:
        n=r.split('\t')[0]; c=R+'/src/c/%s/%s.c'%(n[2:6],n)
        if os.path.exists(c): shutil.move(c,R+'/src/demoted/%s.c'%n)
        log.write('%s\t%s\tdeep-suspect, not fixed\t%s\n'%(n,r.split('\t')[5] if len(r.split('\t'))>5 else '',datetime.date.today()))
sus=R+'/analysis/deep_suspects.txt'
if os.path.exists(sus):
    left=[l for l in open(sus) if l.split() and l.split()[0] not in names]
    open(sus,'w').write(''.join(left))
subprocess.run(['python3',R+'/tools/merge_verified.py','demote'],check=True)
print('demoted',len(gone))
