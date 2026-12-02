#!/bin/bash
# r16x: one --deep --stk-filter-callees audit run of a C file, made to survive interruptions.
# usage: nohup tools/stk_rerun.sh NAME CFILE [extra difftest args] > LOG 2>&1 &
cd /workspace/stronghold_ks; . toolchain/owenv.sh
n=$1; c=$2; shift 2
hdr=$(grep -m1 -o 'sks:[^*]*' "$c"); ret=$(echo "$hdr" | sed -n 's/.*ret=\([a-z]*\).*/\1/p')
[ -z "$ret" ] && ret=$(python3 tools/g2c.py --meta-only $(tools/gfile.sh $n) 2>/dev/null | python3 -c 'import json,sys;print(json.load(sys.stdin)["ret"])')
extra=$(echo "$hdr" | sed -n 's/.*args=\(.*\)$/\1/p')
mkdir -p build/stkrerun; o=build/stkrerun/$n.obj
tools/cc.sh "$c" $o >/dev/null 2>&1 || { echo "$n compile FAILED"; exit 1; }
echo "$n start $(date) ret=$ret extra=$extra $*"
python3 tools/difftest.py ${n:2:4}:${n:7:4} $o --ret $ret --trials 400 --deep --stk-filter-callees $extra "$@" 2>&1 | tail -3; st=${PIPESTATUS[0]}
echo "$n end $(date) difftest exit=$st"
