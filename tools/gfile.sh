#!/bin/bash
# gfile.sh x_SSSS_OOOO -> ghidra decomp file path
n=$1; s=$((16#${n:2:4}+0x1000)); o=$((16#${n:7:4}))
printf "/workspace/stronghold_ks/ghidra_out/code_${GV:-v3}/%08x.c\n" $((s*16+o))
