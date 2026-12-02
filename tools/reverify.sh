#!/bin/bash
# reverify.sh [TRIALS] : re-run difftest on every function in analysis/verified.tsv using the
# committed C in src/c (hand-written ones via their src/manual header). One JSON line each.
cd /workspace/stronghold_ks
T=${1:-400}
one() {
  n=$1; T=$2; c=src/c/${n:2:4}/$n.c
  if [ -f src/manual/$n.c ] && cmp -s src/manual/$n.c $c; then tools/manual_one.sh $n $T; return; fi
  meta=$(python3 tools/g2c.py --meta-only $(tools/gfile.sh $n) 2>/dev/null)
  ret=$(echo "$meta" | python3 -c 'import json,sys;print(json.load(sys.stdin)["ret"])' 2>/dev/null)
  near=$(echo "$meta" | python3 -c 'import json,sys;print(json.load(sys.stdin)["near"])' 2>/dev/null)
  [ -z "$ret" ] && { echo "{\"name\":\"$n\",\"stage\":\"nometa\"}"; return; }
  mkdir -p build/reverify
  tools/cc.sh $c build/reverify/$n.obj >/dev/null 2>&1 || { echo "{\"name\":\"$n\",\"stage\":\"compile\"}"; return; }
  NEAR=""; [ "$near" = "True" ] && NEAR="--near"
  r=$(timeout 900 python3 tools/difftest.py ${n:2:4}:${n:7:4} build/reverify/$n.obj --ret $ret $NEAR --trials $T $DIFFTEST_EXTRA 2>&1 | tail -1)
  echo "{\"name\":\"$n\",\"stage\":\"test\",\"r\":$(echo "$r" | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()))')}"
}
export -f one
grep -v '^#' analysis/verified.tsv | cut -f1 | xargs -P ${P:-8} -I{} bash -c "one {} $T"
