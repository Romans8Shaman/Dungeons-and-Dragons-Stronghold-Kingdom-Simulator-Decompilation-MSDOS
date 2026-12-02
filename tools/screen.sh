#!/bin/bash
# screen.sh TAG NAME... (r16z): background screening of manual drafts - default and deep
# manual_one runs for each name, at most 6 at a time, each memory-capped (DIFFTEST_RSS_CAP_MB,
# default 1000 MB), logs in analysis/runs/scr_TAG_<name>_{def,deep}.txt. Not a counting step
# (fixcheck still decides).
cd /workspace/stronghold_ks; . toolchain/owenv.sh
TAG=$1; shift
export DIFFTEST_RSS_CAP_MB=${DIFFTEST_RSS_CAP_MB:-1000}
for n in "$@"; do echo "$n def"; echo "$n deep"; done | xargs -P 6 -L 1 bash -c '
  if [ "$1" = deep ]; then DIFFTEST_EXTRA=--deep tools/manual_one.sh $0 400 > analysis/runs/scr_'$TAG'_$0_deep.txt 2>&1
  else tools/manual_one.sh $0 400 > analysis/runs/scr_'$TAG'_$0_def.txt 2>&1; fi'
echo SCREEN-DONE > analysis/runs/scr_$TAG.done
