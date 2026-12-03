#!/bin/bash
# fixcheck.sh TAG name... : run src/manual/<name>.c through the default AND --deep difftest (400 trials).
# Names passing both are merged (replacing their old verified C) and removed from
# analysis/deep_suspects.txt; then the status table is rebuilt. r15.
# DEEP_EXTRA (optional) adds options to the deep run only, e.g. --budget 2000000 when the
# original's slower code runs out of the default instruction budget (r16).
# DEEP_EXTRA may include --stk-filter (audit only); then the deep run must keep >=90% OK trials
# after exclusions, and the exclusions are logged to analysis/stkfilter/excluded.tsv (r16o).
cd /workspace/stronghold_ks
TAG=$1; shift
D=analysis/runs/fix_$TAG.jsonl; DD=analysis/runs/fix_${TAG}_deep.jsonl
printf '%s\n' "$@" | xargs -P 8 -I{} tools/manual_one.sh {} 400 > $D
printf '%s\n' "$@" | DIFFTEST_EXTRA="--deep $DEEP_EXTRA" xargs -P 8 -I{} tools/manual_one.sh {} 400 > $DD
python3 - $D $DD $TAG <<'P'
import json,sys
TAG=sys.argv[3]
def ld(f):
    o={}
    for l in open(f):
        j=json.loads(l)
        try:
            r=json.loads(j['r']); res=r['res']; good=res['DIFF']==0 and res['ok']>0
            if 'retaddr' in res:
                # audit-only return-address exclusion (r16z, PROOF part 22): same >=90% OK guard;
                # per-trial reasons are in analysis/stkfilter/retaddr.tsv
                tot=sum(res.values()); good=good and res['ok']*10>=tot*9
            if 'stkalias' in res:
                # audit-only stack-alias filter used (r16o): require >=90% OK after exclusions
                tot=sum(res.values()); good=good and res['ok']*10>=tot*9
                open('analysis/stkfilter/excluded.tsv','a').write('%s\t%s\t%d\t%d\t%d\t%s\n'%(TAG,j['name'],res['stkalias'],res['ok'],tot,'pass' if good else 'fail'))
            o[j['name']]=(good, r)
        except Exception: o[j['name']]=(False,j.get('stage'))
    return o
a=ld(sys.argv[1]); b=ld(sys.argv[2])
good=[n for n in a if a[n][0] and b.get(n,(False,))[0]]
for n in a: print(n,'default',a[n][0],'deep',b.get(n,(None,))[0])
open('/tmp/fixgood.txt','w').write(','.join(good))
P
G=$(cat /tmp/fixgood.txt)
if [ -n "$G" ]; then
  python3 - $D $G <<'P'
import json,sys
keep=set(sys.argv[2].split(','))
src=sys.argv[1]; out=src.replace('.jsonl','_good.jsonl')
open(out,'w').writelines(l for l in open(src) if json.loads(l)['name'] in keep)
P
  MERGE_REPLACE=$G python3 tools/merge_verified.py $TAG ${D%.jsonl}_good.jsonl
  echo "$G" | tr ',' '\n' > /tmp/fg; grep -vxFf /tmp/fg analysis/deep_suspects.txt > /tmp/ds; cat /tmp/ds > analysis/deep_suspects.txt
  grep -qF "${D%.jsonl}_good.jsonl" analysis/status_runs.txt || echo "$(cat analysis/status_runs.txt) ${D%.jsonl}_good.jsonl" > analysis/status_runs.txt
fi
python3 tools/status.py analysis/status_r15.tsv $(cat analysis/status_runs.txt) | tail -1
