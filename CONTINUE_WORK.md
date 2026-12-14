> **Note — handoff snapshot (December 1, 2026).** This document is a continuation/handoff snapshot from early in the project, kept unchanged below for the record. The work it describes is **finished**: the decompilation is complete (525 of 525 real functions functional, 480 of 525 strict) and shipped in the release "D&D Stronghold Release (MSDOS rebuild)" v1.0. The closing parts of `PROGRESS.md` carry the final record.

# Stronghold (Kingdom Simulator) decompile: continuation notes

## What the game is
- **Stronghold: Kingdom Simulator**, the 1993 DOS game from Stormfront Studios and SSI, sold by GOG as a DOSBox package. This is **not** Firefly's Stronghold or Stronghold HD.
- Target binary: `original/STRONG/STRONG.EXE` plus `STRONG.DAT`.
  - Size: 511280 bytes.
  - sha256: `aebde62f1546aa19f0a188f5aa7224145f4575749c1cb08c2f25801ac98ec8cd`.
- `original/` is the read-only extract of the GOG package. The GOG zip and its sha256 are in the project root. **Never modify `original/`**. All runs use copies under `testdir/`.

## Binary facts
- MZ executable.
  - Header: 7680 bytes.
  - Load image: 128032 bytes.
  - 1832 relocations.
  - SS:SP = 1d5a:0080.
- The string "Borland C++ - Copyright 1991 Borland Intl." identifies Borland C++ 2.0/3.0.
  - Large model, with 286 code (`enter`/`leave`).
- Overlays use **Borland VROOMM**.
  - The FBOV header sits at file offset 128032. The segment table is at 0x14570 and has 91 entries of 8 bytes (seg, maxoff, flags, minoff).
  - Segment flags:
    - 1 = resident code: 0000 (Borland RTL), 0301, 038e, 03aa, 0403.
    - 0 = data: DGROUP = 0x1410 = entry 80.
    - 3 = overlay stub: 51 overlays, entries 28–79.
  - Stub layout: `CD 3F`, then an 0x20-byte header, then 5-byte entries.
  - Overlay relocation values are *segment-table index × 8*.
  - ov34 is empty. ov28 (flat seg 1e00) is hand-written asm graphics code.
- The game reaches globals with `mov ax,seg; mov es,ax; es:[..]`. Some functions assume DS=DGROUP, and some use far data segments such as 0x06b3.

## Pipeline
1. `tools/flatten.py` → `analysis/STRONG_FLAT.EXE` and `analysis/overlays.json`.
   - Each overlay goes into its own new segment, and each stub entry is rewritten as `jmp far`.
   - The image loads at base 0x1000, so Ghidra seg = flat seg + 0x1000.
   - Names in C use the flat (load-relative) seg: `x_SSSS_OOOO`.
2. **Ghidra 12.2** (x86 16-bit real mode) project in `ghidra_out/sks.gpr`.
   - Scripts are in `tools/ghidra_scripts/`:
     - `SksSeed`: function seeds from `analysis/seeds.txt`.
     - `SksMap`: writes `funcs_v2.tsv`. That table has 1414 functions, 429 of them thunks.
     - `SksHelpers`: register and stack signatures for the Borland RTL helpers. It covers LXMUL@ 0938, LDIV/LUDIV/LMOD/LUMOD 09c4/09cb/09d3/09db, LXLSH/LXRSH/LXURSH 0a72/0a93/0ab3, PADD@ 0ad4 and SCOPY@ 094f.
     - `ExportDecomp`: writes `code_v3/`.
     - `SksData`: writes `data_v3.tsv`.
     - `SksVars`: writes `vars_v3.tsv`.
   - Driver scripts: `tools/ghidra_rebuild.sh` (full v2 import) and `tools/ghidra_v3.sh` (helper signatures plus re-export, about 15 min).
3. **Asm reconstruction** (byte-identical).
   - `tools/asmrec.py` writes `src/asm/seg_XXXX.asm`: 56 code segments, all overlays and resident segments, with `src/asm/tasm.inc` for TASM encodings.
   - `tools/build_from_asm.py` reassembles them with NASM into `build/STRONG_asm.EXE`. Its sha256 is **identical to the original** (re-verified at handoff).
4. **C reconstruction**, verified equivalent, *not* byte-identical.
   - `tools/g2c.py` converts the Ghidra C to Watcom C, written to `src/auto/x_SSSS_OOOO.c`. It uses `src/ghidra.h` and `src/sks.h`.
   - `tools/cc.sh` compiles with Open Watcom `wcc -ml -2 -ecc -zdp -zu -zc -os -zl -zld`.
   - `tools/omf.py` is the OMF linker. `src/rt/wchelp.asm` holds the Watcom long helpers plus the Borland-exact `sks_PADD`.
   - `tools/difftest.py` runs the original function and the compiled one in Unicorn 16-bit, on identical randomized state (400 trials).
     - It compares AX/AL/DX (by return kind), SI, DI, BP, DS, SP delta, the call/int/in/out trace, and all memory outside the stack and scratch window.
     - Callees are traced, and in 25% of trials they are mocked.
     - A pointer to a stack local is compared as `STK`, because frame layouts legitimately differ.
     - The return width is narrowed only when every direct caller ignores AH/DX and the function's address is never taken (`tools/retuse.py`).
   - `tools/auto_one.sh <ghidra file>` runs convert → compile → difftest and prints one JSON line.
   - **PASS = DIFF=0 and at least one OK (non-budget) trial.**
5. `tools/promote.py RUN.jsonl` copies PASS functions to `src/c/<seg>/`, compiles them to `build/c/`, and writes:
   - `analysis/verified.tsv`
   - `build/manifest_pass.txt` (overlay functions)
   - `analysis/verified_resident.txt`
6. `tools/build_exe.py MANIFEST OUT.EXE` builds a hybrid EXE.
   - Compiled code is appended to its overlay, and the original entry is patched to `jmp near` into it.
   - New relocations are written in VROOMM index×8 form, and later overlays are shifted.
   - Only overlay functions are supported, not resident ones.
   - `build/STRONG_t1.EXE` (with `src/ov30/x_1ed2_0000.c`) boots in DOSBox.

## Status at handoff (Dec 1, 2026 ~18:40 ET)
- Git: local only, at the commit containing this file (see `git log -1`). The previous commit was 4351ca7.
- **r7 is the latest status for every function**: 771 non-RTL, non-ov28 functions, Ghidra v3, 400 trials each. The per-function table is in `analysis/status_r7.tsv`.

| status | count |
|---|---|
| PASS (verified equivalent) | 197 (194 overlay, 3 resident) |
| DIFF | 182 |
| compile error | 67 |
| noOK (every trial hit the budget) | 3 |
| skipped: Ghidra artifacts | 250 (in_DX 85, extraout_AH 51, unaff_SS 47, in_AX 31, unaff_ES 9, unaff_BP 7, swi 5, other 15) |
| skipped: multi-farseg | 37 |
| skipped: nodef | 35 |

- About the DIFF count:
  - `tools/stats.py` reports DIFF 168 + test-crash 14. Those 14 are **not crashes**: they are DIFF records whose JSON line was truncated at 600 characters in `auto_one.sh`.
  - `analysis/status_r7.tsv` parses them correctly.
- Earlier runs used older tool states and are history only:

| run | PASS | DIFF | compile | crash | total |
|---|---|---|---|---|---|
| r1 | 10 | 12 | 20 | 4 | 138 |
| r2 | 57 | 88 | 60 | 12 | 325 |
| r3 | 84 | 106 | 118 | 19 | 499 |
| r4 | 106 | 159 | 62 | 100 | 679 |
| r5 | 106 | 154 | 70 | 27 | 577 (partial) |
| r6 | 142 | 196 | 67 | 41 | 771 |

  - r4's 100 crashes were mostly a harness bug: a `sed` edit broke the regexes in `omf.py` (FUNRE became FUSRE, giving a NameError). It was fixed before r5. r7 has no FUNRE errors.
- Run logs are in `analysis/runs/auto_r1..r7.jsonl`. DIFF classes are in `analysis/diffclasses_r7.txt`, and compile classes in `analysis/compile_errs_r7.txt`.

## What is NOT done / not 1:1
- **The C is not 1:1.** No licensed Borland C++ 3.x was available. Turbo C++ 1.01 and 2.01 downloads failed, so `toolchain/tc201.zip` and `tcpp101.zip` are 0-byte placeholders. Open Watcom output is *equivalent under difftest*, not byte-identical. Fuzzing has limits: a boundary mutant (`n<=0x16`) went undetected in mutation tests.
- Only the asm rebuild (`build/STRONG_asm.EXE`) is byte-identical.
- There is no whole-game C EXE. No hybrid EXE was built from the 197 PASS set, and no demo-compare was run for it.
- DOSBox evidence so far:
  - `build/STRONG_t1.EXE` (one C function) boots to the attract demo.
  - The identity check of the unmodified binary (`runs/idcheck.seq` vs `runs/demo_ref_90.seq`) gave 15/15 frames equal as a prefix, then 1 extra frame. So demo_compare is timing-sensitive at the tail and gives **MATCH-PREFIX** rather than MATCH even for the original. Treat MATCH-PREFIX with the full reference prefix equal as the pass criterion, and confirm with a second run.
- Game start and save/load in the testdir copy have not been tested with reconstructed code. Saves are in `testdir/orig/STRONG/STRONG.SAV`.

## Remaining classes and how to fix them
- **Ghidra artifacts.** Most `in_DX`/`in_AX` hits are inside RTL helpers or calls with register arguments.
  - Add `SksHelpers`-style custom-storage signatures for the remaining register-ABI callees, then rerun `tools/ghidra_v3.sh`.
  - `extraout_AH`: the callee returns AL only. Set its return type to byte in Ghidra.
  - `unaff_SS`: g2c already rewrites `(local, unaff_SS)` and `CONCAT22(unaff_SS, local)` into far `&local`. The remaining cases are pointer variables that hold SS offsets.
- **multi-farseg**: the function uses more than one non-DGROUP far data segment. Extend g2c's `es_segs`/`MK_Sxxxx` to choose the segment per access from the ES load before it.
- **DIFF "call" / "STK+call"**:
  - Lost high words of `long` returns. Example: x_2463_2101, where `f_1337_0020` returns DX:AX but Ghidra gave it 2 bytes. Fix the callee return length in Ghidra (data_v3.tsv retlen).
  - Argument-count mismatches. Compare the pushes in `tools/sksdis.py SEG:OFF n` against the C call.
- **DIFF "ax"/"al"**: AH garbage in bool-like returns that have no proven callers (`retuse.ret_kind` is None) or whose address is taken. Either reproduce the AH value exactly in C or prove the callers.
- **DIFF "mem"**:
  - Near (2-byte) pointer vars that g2c bases on DGROUP (`NP`) but that really hold ES/SS offsets. g2c's `from_far()` and `offvar`/`segsrcs` handle the common cases.
  - Signed vs unsigned compares from Ghidra `byte` types.
- **compile**:
  - W102/W124/W131/W200 are warnings promoted to errors by `-we`. Add the missing prototypes and casts in g2c, or relax them per class.
  - E1029 (lvalue casts) and E1011 (undeclared `uRam…`/`func_0x…` names) need g2c rewrites.
- **noOK**: raise `--budget` for those 3 functions.
- The truncated JSON in `auto_one.sh` (`[:600]`) should be raised or the record parsed by regex. Without that, stats.py mislabels DIFFs as crashes.

## Resume commands (Linux; paths assume /workspace/stronghold_ks)
```
# toolchain env
export JAVA_HOME=/usr/lib/jvm/java-25-openjdk-amd64      # Ghidra 12.2 needs JDK 21+ (25 used)
. toolchain/owenv.sh                                      # Open Watcom (bundled in toolchain/ow)
# one function
GV=v3 TRIALS=400 tools/auto_one.sh $(tools/gfile.sh x_2391_0466)
python3 tools/difftest.py 2391:0466 build/auto/x_2391_0466.obj --ret void --trials 400
python3 tools/sksdis.py 2391:0466 60
# full sweep (about 40 min, 7 parallel)
grep -L -E "@ (1000|2e00):" ghidra_out/code_v3/*.c > /tmp/sks_v3.txt
cat /tmp/sks_v3.txt | GV=v3 TRIALS=400 xargs -P 7 -n 1 tools/auto_one.sh > analysis/runs/auto_r8.jsonl
python3 tools/stats.py analysis/runs/auto_r8.jsonl; python3 tools/diffcls.py analysis/runs/auto_r8.jsonl
python3 tools/promote.py analysis/runs/auto_r8.jsonl
# asm rebuild check (must print the original sha256)
python3 tools/build_from_asm.py && sha256sum build/STRONG_asm.EXE
# hybrid EXE + DOSBox attract-demo compare (Xvfb + dosbox 0.74-3 + xdotool + imagemagick)
python3 tools/build_exe.py build/manifest_pass.txt build/STRONG_pass.EXE
tools/demo_compare.sh build/STRONG_pass.EXE pass 90     # prints ref/test/prefix-equal and MATCH / MATCH-PREFIX / MISMATCH
```
- `demo_compare.sh` copies `testdir/orig/STRONG` to `testdir/<tag>`, swaps in the EXE, boots DOSBox on a private Xvfb display, presses Enter at "use previous configuration", grabs frames at about 4 fps for N seconds, and compares the stable-frame sequence with `runs/demo_ref_<N>.seq`.
- If a hybrid EXE fails, bisect the manifest. Appending code grows the overlays, so also check the VROOMM overlay buffer size.

## Toolchain: included vs to install
- Included in `toolchain/`:
  - `ghidra_12.2_PUBLIC/` (Ghidra 12.2)
  - `ow/` (Open Watcom v2 snapshot, Linux binaries `binl64`)
  - `owenv.sh`
- Must be installed (Debian/Ubuntu apt): `openjdk-25-jdk` (or 21), `nasm`, `dosbox` (0.74-3), `xvfb`, `xdotool`, `imagemagick`, `python3` with `unicorn`, `capstone`, `numpy`.
- Windows note: the tools are Linux/bash scripts. Use them under Linux or WSL. Ghidra and Open Watcom also exist for Windows, but `owenv.sh` points to the Linux binaries.

## Files
- `src/asm/`: byte-identical asm of all 56 code segments.
- `src/auto/`: last g2c output for every attempted function. **Only the ones listed in `analysis/verified.tsv` are verified.**
- `src/c/`: the promoted PASS functions.
- `src/ov30/`: one hand-written function.
- `analysis/`: flat image, overlay map, status tables, run logs.
- `ghidra_out/`: Ghidra project and exports (v2, v3).
- `build/`: rebuilt EXEs and objects (regenerable).
- `testdir/`: DOSBox game copies.
- `runs/`: DOSBox frame captures and sequences.
