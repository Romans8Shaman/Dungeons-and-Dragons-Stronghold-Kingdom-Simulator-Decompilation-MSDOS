#!/bin/bash
# r16x/r16z: one --deep --stk-filter-callees audit run of a C file, made to survive interruptions
# and memory-safe (r16z): 400 trials as 4 chunks of 100 (seeds SEED0..SEED0+3), at most 2 chunks at a
# time, each under a 2500 MB RSS cap (difftest --rss-cap-mb: exits 3 with RSS-CAP above it). A
# capped chunk counts as failed. The summary applies the same 90% OK guard as fixcheck.sh.
# usage: nohup tools/stk_rerun.sh NAME CFILE [extra difftest args] > LOG 2>&1 &
cd /workspace/stronghold_ks; . toolchain/owenv.sh
n=$1; c=$2; shift 2
CAP=${STK_RSS_CAP_MB:-2500}; SEED0=${STK_SEED0:-1234}
hdr=$(grep -m1 -o 'sks:[^*]*' "$c"); ret=$(echo "$hdr" | sed -n 's/.*ret=\([a-z]*\).*/\1/p')
[ -z "$ret" ] && ret=$(python3 tools/g2c.py --meta-only $(tools/gfile.sh $n) 2>/dev/null | python3 -c 'import json,sys;print(json.load(sys.stdin)["ret"])')
extra=$(echo "$hdr" | sed -n 's/.*args=\(.*\)$/\1/p')
mkdir -p build/stkrerun; o=build/stkrerun/$n.obj; W=build/stkrerun/$n.chunks; rm -rf $W; mkdir -p $W
tools/cc.sh "$c" $o >/dev/null 2>&1 || { echo "$n compile FAILED"; exit 1; }
echo "$n start $(date) ret=$ret extra=$extra $* chunks=4x100 cap=${CAP}MB"
chunk() { python3 tools/difftest.py ${n:2:4}:${n:7:4} $o --ret $ret --trials 100 --seed $((SEED0+$1)) \
            --deep --stk-filter-callees --rss-cap-mb $CAP $extra "${@:2}" > $W/c$1.out 2>&1; echo $? > $W/c$1.st; }
chunk 0 "$@" & chunk 1 "$@" & wait
chunk 2 "$@" & chunk 3 "$@" & wait
python3 - $n $W <<'P'
import json,sys,glob,os
n,W=sys.argv[1:3]; tot={'ok':0,'DIFF':0,'budget':0,'stkalias':0}; bad=[]; first=None; ex=[]
for k in range(4):
    st=open(f'{W}/c{k}.st').read().strip(); out=open(f'{W}/c{k}.out').read()
    js=[l for l in out.splitlines() if l.startswith('{')]
    if not js: bad.append(f'c{k}:exit{st}:'+(out.strip().splitlines() or ['no output'])[-1][:80]); continue
    r=json.loads(js[-1]); print(f'chunk{k}', json.dumps(r['res']), 'exit', st)
    for key in tot: tot[key]+=r['res'].get(key,0)
    if r.get('first') and not first: first=r['first']
    ex+=r.get('stkalias_ex',[])
T=sum(tot.values()); guard=tot['ok']*10>=T*9 if T else False
ok=not bad and tot['DIFF']==0 and tot['ok']>0 and guard
print('SUMMARY',n,json.dumps(tot),'total',T,'guard90',guard,'failed_chunks',bad,'=>','PASS' if ok else 'FAIL')
if first: print('first DIFF:',first[:600])
for e in ex[:3]: print('excluded example:',e[:300])
P
echo "$n end $(date)"
