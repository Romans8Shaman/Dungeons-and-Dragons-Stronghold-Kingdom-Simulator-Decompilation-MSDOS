#!/bin/bash
# demo_compare.sh <EXE> <tag> [seconds] : run attract demo on a testdir copy with EXE, compare
# stable-frame sequence with the original's (runs/demo_ref_<seconds>.seq, created on first use).
cd /workspace/stronghold_ks
EXE=$1; TAG=$2; SEC=${3:-90}
if [ ! -f runs/demo_ref_$SEC.seq ]; then
  rm -rf runs/ref_$SEC; tools/record.sh testdir/orig runs/ref_$SEC 96 $SEC >/dev/null
  python3 tools/stableseq.py runs/ref_$SEC > runs/demo_ref_$SEC.seq
fi
rm -rf testdir/$TAG runs/$TAG; mkdir -p testdir/$TAG
cp -r testdir/orig/STRONG testdir/$TAG/; cp "$EXE" testdir/$TAG/STRONG/STRONG.EXE
tools/record.sh testdir/$TAG runs/$TAG 97 $SEC >/dev/null
python3 tools/stableseq.py runs/$TAG > runs/$TAG.seq
python3 - "$SEC" "$TAG" <<'P'
import sys
a=open('runs/demo_ref_%s.seq'%sys.argv[1]).read().split(); b=open('runs/%s.seq'%sys.argv[2]).read().split()
n=min(len(a),len(b)); same=sum(1 for i in range(n) if a[i]==b[i])
print('ref',len(a),'test',len(b),'prefix-equal',same, 'MATCH' if a==b else ('MATCH-PREFIX' if a[:n]==b[:n] else 'MISMATCH'))
P
