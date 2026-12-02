#!/bin/bash
# mtest.sh TRIALS name... : run manual_one.sh on several functions (parallel 4), print a short summary
T=$1; shift
printf "%s\n" "$@" | xargs -P ${P:-4} -I{} /workspace/stronghold_ks/tools/manual_one.sh {} $T | python3 -c "
import json,sys
for l in sys.stdin:
    j=json.loads(l)
    if j['stage']!='test': print(j['name'],j['stage'],(j.get('err') or '')[:400]); continue
    r=json.loads(j['r']); print(j['name'],r['res'],'narrowed',r['narrowed'],(r['first'] or '')[:400])
"
