#!/bin/bash
# Re-import analysis/STRONG_FLAT.EXE into ghidra_out/sks, seed functions, export map + decomp.
set -e
cd /workspace/stronghold_ks
export JAVA_HOME=/usr/lib/jvm/java-25-openjdk-amd64
G=toolchain/ghidra_12.2_PUBLIC/support/analyzeHeadless
V=${1:-v2}
python3 tools/mkseeds.py
$G ghidra_out sks -import analysis/STRONG_FLAT.EXE -overwrite -scriptPath tools/ghidra_scripts \
  -preScript SksSeed.java /workspace/stronghold_ks/analysis/seeds.txt \
  -postScript SksMap.java /workspace/stronghold_ks/ghidra_out/funcs_$V.tsv > ghidra_out/import_$V.log 2>&1
rm -rf ghidra_out/code_$V
$G ghidra_out sks -process STRONG_FLAT.EXE -noanalysis -scriptPath tools/ghidra_scripts \
  -postScript ExportDecomp.java /workspace/stronghold_ks/ghidra_out/code_$V > ghidra_out/decomp_$V.log 2>&1
echo done $V
