#!/bin/bash
# scr_show.sh TAG : one line per screened run (r16z)
cd /workspace/stronghold_ks
for f in analysis/runs/scr_$1_*_d*.txt; do python3 - "$f" <<'PY'
import sys,json,re
t=open(sys.argv[1]).read(); n=sys.argv[1].split('/')[-1]
m=re.search(r'\{"name".*\}',t)
try:
    d=json.loads(m.group(0)); r=json.loads(d['r']); print(n, r['res'], r['cov'], (r['first'] or '')[:160])
except Exception: print(n, 'ERR', t[-200:].replace('\n',' '))
PY
done
