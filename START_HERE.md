> **Note — early-project snapshot.** This document is the starting guide written early in the project, kept unchanged below for the record. The decompilation it describes is now **complete**: 525 of 525 real functions functional (480 of 525 strict), shipped in the release "D&D Stronghold Release (MSDOS rebuild)" v1.0. For the final state of the project, see the closing parts of `PROGRESS.md` and `CHANGES.md`.

# Stronghold Decompile: start here

**Project:** a reverse-engineering decompile of *Stronghold: Kingdom Simulator*, the 1993 DOS game in its GOG DOSBox edition (not Stronghold HD).

**What exists:**
- **Byte-identical asm rebuild.** `src/asm/` (56 code segments) reassembles via `tools/build_from_asm.py` into `build/STRONG_asm.EXE`. Its sha256 is `aebde62f1546aa19f0a188f5aa7224145f4575749c1cb08c2f25801ac98ec8cd`, the same as the original `STRONG.EXE`.
- **C reconstruction (partial, not 1:1).** 197 of 771 game functions pass differential testing (DIFF=0 in 400 randomized emulator trials) against the original code. They are compiled with Open Watcom, not Borland, so the C is *verified equivalent*, not byte-identical.
- **Latest per-function status:** `analysis/status_r7.tsv`. Verified list: `analysis/verified.tsv`.

**Rules that applied to this work:**
- `original/` is the read-only GOG extract. Run only copies, under `testdir/`.
- The git repository is local only.

**Next:** read `CONTINUE_WORK.md`. It covers the pipeline, exact resume commands, run history r1–r7, what is not done, and how to fix each remaining failure class.

**Key commands:**
- `python3 tools/build_from_asm.py`: asm rebuild check.
- `GV=v3 tools/auto_one.sh $(tools/gfile.sh x_SSSS_OOOO)`: convert, compile and test one function.
- `tools/demo_compare.sh <EXE> <tag> 90`: DOSBox attract-demo comparison against the original.
