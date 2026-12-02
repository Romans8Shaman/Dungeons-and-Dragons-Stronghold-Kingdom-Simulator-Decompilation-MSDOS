#!/bin/bash
# manual_one.sh x_SSSS_OOOO [trials] : compile src/manual/<name>.c and difftest it.
# Hand-written or hand-fixed C. The ret kind / near flag come from a header
# comment in the file:  /* sks: ret=ax near=0 */  (ret: void|al|ax|dxax).
# Prints one JSON line (same shape as auto_one.sh, stage "test", source "manual").
cd /workspace/stronghold_ks
name=$1; src=src/manual/$name.c
[ -f "$src" ] || { echo "{\"name\":\"$name\",\"stage\":\"missing\"}"; exit 1; }
hdr=$(grep -m1 -o 'sks:[^*]*' "$src")
ret=$(echo "$hdr" | sed -n 's/.*ret=\([a-z]*\).*/\1/p'); ret=${ret:-ax}
near=$(echo "$hdr" | sed -n 's/.*near=\([01]\).*/\1/p')
extra=$(echo "$hdr" | sed -n 's/.*args=\(.*\)$/\1/p')
mkdir -p build/manual
if ! err=$(tools/cc.sh $src build/manual/$name.obj 2>&1); then
  echo "{\"name\":\"$name\",\"stage\":\"compile\",\"source\":\"manual\",\"err\":$(echo "$err" | head -6 | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()[:1000]))')}"; exit 1; fi
NEAR=""; [ "$near" = "1" ] && NEAR="--near"
seg=${name:2:4}; off=${name:7:4}
r=$(timeout 900 python3 tools/difftest.py $seg:$off build/manual/$name.obj --ret $ret $NEAR --trials ${2:-${TRIALS:-400}} $extra $DIFFTEST_EXTRA 2>&1 | tail -1)
echo "{\"name\":\"$name\",\"stage\":\"test\",\"source\":\"manual\",\"r\":$(echo "$r" | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()))')}"
