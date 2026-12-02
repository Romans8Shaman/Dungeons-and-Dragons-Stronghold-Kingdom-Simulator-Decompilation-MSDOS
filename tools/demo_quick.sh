#!/bin/bash
# demo_quick.sh <manifest> <tag> <display> [sec] : build hybrid from manifest, boot attract demo,
# report max frame brightness (demo reached => BOOTS-DEMO)\n# and how many stable demo frames match the local original-EXE run (runs/ctl.seq).
cd /workspace/stronghold_ks
M=$1; TAG=$2; D=$3; SEC=${4:-35}
SKS_PADONLY=$SKS_PADONLY python3 tools/build_exe.py "$M" build/q_$TAG.EXE >/dev/null || { echo "$TAG BUILD-FAIL"; exit 1; }
# r16z: also put the verified resident (main-program) functions in, in place
# (tools/patch_resident.py); SKS_NORES=1 skips this. Any that do not fit must be in
# analysis/difftest_only.txt (not counted).
if [ -z "$SKS_NORES" ]; then
  python3 tools/patch_resident.py build/q_$TAG.EXE build/q_$TAG.res.EXE analysis/verified_resident.txt > runs/q_$TAG.res.txt 2>&1 \
    && mv build/q_$TAG.res.EXE build/q_$TAG.EXE || { echo "$TAG RESIDENT-PATCH-FAIL"; exit 1; }
fi
rm -rf testdir/q_$TAG runs/q_$TAG; mkdir -p testdir/q_$TAG
cp -r testdir/orig/STRONG testdir/q_$TAG/; cp build/q_$TAG.EXE testdir/q_$TAG/STRONG/STRONG.EXE
tools/record.sh testdir/q_$TAG runs/q_$TAG $D $SEC >/dev/null 2>&1
MX=0; for f in $(ls runs/q_$TAG/fr | awk 'NR%8==0'); do
  v=$(convert runs/q_$TAG/fr/$f -colorspace gray -format '%[fx:int(mean*100)]' info:); [ $v -gt $MX ] && MX=$v; done
[ $MX -ge 20 ] && R=BOOTS-DEMO || R=NO-DEMO
python3 tools/stableseq.py runs/q_$TAG > runs/q_$TAG.seq
SQ=$(python3 - runs/q_$TAG.seq <<'PY'
import sys
a=open('runs/ctl.seq').read().split(); b=open(sys.argv[1]).read().split()
n=min(len(a),len(b)); k=0
while k<n and a[k]==b[k]: k+=1
print('seq=%d prefix=%d'%(len(b),k))
PY
)
echo "$TAG maxbright=$MX $R $SQ"
rm -rf testdir/q_$TAG
