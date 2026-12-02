#!/bin/bash
# covcheck.sh TAG NAME... (r16z): COVDUMP coverage check, default + deep (400 trials each,
# at most 6 runs at a time, 1000 MB cap). Writes analysis/runs/cov_TAG_<name>_{def,deep}.txt
# (uncovered offsets) and _run.txt (result line); prints a summary per function: the offsets
# not reached in either run that lie inside the function's own code (up to its last ret).
cd /workspace/stronghold_ks; . toolchain/owenv.sh
TAG=$1; shift
export DIFFTEST_RSS_CAP_MB=${DIFFTEST_RSS_CAP_MB:-1000}
for n in "$@"; do echo "$n def"; echo "$n deep"; done | xargs -P 6 -L 1 bash -c '
  if [ "$1" = deep ]; then X=--deep; else X=; fi
  DIFFTEST_EXTRA=$X COVDUMP=analysis/runs/cov_'$TAG'_$0_$1.txt tools/manual_one.sh $0 400 > analysis/runs/cov_'$TAG'_$0_$1_run.txt 2>&1'
for n in "$@"; do python3 - $TAG $n <<'PY'
import sys,subprocess,re,json
tag,n=sys.argv[1:]
d=set(open(f'analysis/runs/cov_{tag}_{n}_def.txt').read().split()); e=set(open(f'analysis/runs/cov_{tag}_{n}_deep.txt').read().split())
# r16z: the function's full extent by recursive descent (tools/fnextent.py); showasm
# stopped at the first ret within 0x200 bytes and missed later code (x_4f37_0813)
sys.path.insert(0,'tools'); import fnextent
own=set(fnextent.reach(n)); end=max(own) if own else 0
both=sorted((int(x,16) for x in d&e),key=int)
inside=[x for x in both if x in own]
res=[]
for k in ('def','deep'):
    t=open(f'analysis/runs/cov_{tag}_{n}_{k}_run.txt').read()
    m=re.search(r'res\\\\?": (\{[^}]*\}).*?cov\\\\?": ([0-9.]+)',t); res.append(m.group(0)[:90] if m else t[:120])
rr=[re.search(r'"res\\\\?": (\{[^}]*\})',open(f'analysis/runs/cov_{tag}_{n}_{k}_run.txt').read().replace('\\\\','')) for k in ('def','deep')]
print(n,'| def',rr[0] and rr[0].group(1),'deep',rr[1] and rr[1].group(1),'| unreached in both runs, inside own code (reachable, to %x):'%end,' '.join('%x'%x for x in inside) or 'none')
PY
done
