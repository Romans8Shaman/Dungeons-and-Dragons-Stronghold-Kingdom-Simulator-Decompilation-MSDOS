#!/bin/bash
# auto_one.sh <ghidra decomp file> : convert -> compile -> difftest ; prints one JSON line
cd /workspace/stronghold_ks
f=$1
meta=$(python3 tools/g2c.py "$f")
if echo "$meta" | grep -q '"skip"'; then echo "$meta"; exit 0; fi
name=$(echo "$meta" | python3 -c 'import json,sys;print(json.load(sys.stdin)["name"])')
ret=$(echo "$meta" | python3 -c 'import json,sys;print(json.load(sys.stdin)["ret"])')
near=$(echo "$meta" | python3 -c 'import json,sys;print(json.load(sys.stdin)["near"])')
mkdir -p build/auto
if ! err=$(tools/cc.sh src/auto/$name.c build/auto/$name.obj 2>&1); then
  echo "{\"name\":\"$name\",\"stage\":\"compile\",\"err\":$(echo "$err" | head -3 | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()[:300]))')}"; exit 0; fi
NEAR=""; [ "$near" = "True" ] && NEAR="--near"
seg=${name:2:4}; off=${name:7:4}
r=$(timeout 600 python3 tools/difftest.py $seg:$off build/auto/$name.obj --ret $ret $NEAR --trials ${TRIALS:-400} 2>&1 | tail -1)
echo "{\"name\":\"$name\",\"stage\":\"test\",\"r\":$(echo "$r" | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()[:4000]))')}"
