#!/bin/bash
# Finish the M1 chunked gate for x_488d_000e after the 2026-12-10 runtime
# restart interrupted the first script: default seed 3108 (chunks 3101-3107
# are complete in this directory), then deep seeds 4101-4108.
cd /workspace/stronghold_ks
OUT=analysis/deviation/488d/run1
OBJ=build/manual/x_488d_000e.obj
ARGS="--ret void --plant d9097=0-21c --budget 20000000"
python3 tools/difftest.py 488d:000e $OBJ $ARGS --trials 50 --seed 3108 > $OUT/default_s3108.txt 2>&1
echo "default seed 3108 done: $(tail -1 $OUT/default_s3108.txt)"
for i in 1 2 3 4 5 6 7 8; do
  seed=$((4100+i))
  python3 tools/difftest.py 488d:000e $OBJ $ARGS --deep --trials 50 --seed $seed > $OUT/deep_s$seed.txt 2>&1
  echo "deep seed $seed done: $(tail -1 $OUT/deep_s$seed.txt)"
done
echo ALL_CHUNKS_DONE
