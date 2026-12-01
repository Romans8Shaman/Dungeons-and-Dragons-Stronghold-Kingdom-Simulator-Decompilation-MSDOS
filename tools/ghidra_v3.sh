#!/bin/bash
# v3: v2 project + Borland RTL helper signatures (SksHelpers) -> code_v3, data_v3, vars_v3
set -e; cd /workspace/stronghold_ks
export JAVA_HOME=/usr/lib/jvm/java-25-openjdk-amd64
G=toolchain/ghidra_12.2_PUBLIC/support/analyzeHeadless
rm -rf ghidra_out/code_v3
$G ghidra_out sks -process STRONG_FLAT.EXE -noanalysis -scriptPath tools/ghidra_scripts \
  -preScript SksHelpers.java -postScript ExportDecomp.java /workspace/stronghold_ks/ghidra_out/code_v3 \
  -postScript SksData.java /workspace/stronghold_ks/ghidra_out/data_v3.tsv \
  -postScript SksVars.java /workspace/stronghold_ks/ghidra_out/vars_v3.tsv > ghidra_out/v3.log 2>&1
echo done v3
