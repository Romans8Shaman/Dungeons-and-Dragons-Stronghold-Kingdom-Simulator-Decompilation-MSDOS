# Stack-alias audit filter (--deep --stk-filter): evidence (r16o)

Audit only. Never used by the normal test or the counting rule. Requires --deep.

## What it does
A code hook on the function's own instructions (original range and our scratch copy) checks every
explicit memory operand. A trial is excluded (status `stkalias`) if either side reads or writes
the live stack (at or above the current SP: its own locals, saved registers, return address and
argument slots) through a segment value other than the stack segment, i.e. through a random far
pointer that happens to alias the call frame. Frame layouts differ between Borland and Watcom, so
such a trial tests the compiler's stack layout, not the C.

A first version using unicorn memory-access hooks was discarded: even an empty read hook changes
emulation results in unicorn 2.1.4 (16-bit) — 20 trials of x_2f6d_1cfb went from 20 ok to 5 ok / 12 DIFF.
The final version uses only a code hook (already used for coverage).

## Safety check: the filter changes nothing else
Each function was run 400 deep trials with and without the filter, logging per-trial status
(*.f.tl / *.n.tl). Every non-excluded trial has the identical status in both runs (0 mismatches).

| function | no filter | with filter | excluded (were DIFF / ok) |
|---|---|---|---|
| x_4a95_028d | ok 393 DIFF 5 budget 2 | ok 391 DIFF 0 budget 2 | 7 (5 / 2) |
| x_2f6d_1cfb | ok 396 DIFF 1 budget 3 | ok 393 DIFF 0 budget 3 | 4 (1 / 3) |
| x_2f6d_1a2f | ok 396 DIFF 4 budget 0 | ok 393 DIFF 0 budget 0 | 7 (4 / 3) |

## Worked proof: x_4a95_028d, trial args [58846, 65534, 100, 65535, 5, 55]
(trace: trace_028d.txt, produced by tools/trialtrace.py)
- Random global g_908e = 9c80:1a76, so record k starts at linear 0x9E276 + 0x37*k.
- Record 132's "side" byte (+0x1a) is at 9c80:36ec = linear 0x9FEEC = SS:FEEC.
- In the original, BP = FEEE, so SS:FEEC is the original's local `[bp-2]` (best distance, = 0xFFFF).
  Its low byte 0xFF equals side = -1, so the original "finds" record 132 and stores 132 to *out
  (the mem DIFF: orig 132 at 0x10e5be, ours 0).
- Our Watcom build keeps `best` in DI and has no local at bp-2; that stack byte holds something
  else, so ours finds no match.
- The filter log for this trial: ('R', 'mov al, byte ptr es:[bx + 0x1a]', '9c80:36ec', '0x9feec').
So the excluded trial really does access the function's own frame. NOTE: in every case seen so
far the access is a READ of the frame (the record walk runs into the stack), not a write.

## Counting guard
A function cleared with the filter must still have >= 360 of 400 deep trials OK (90%) after
exclusions, plus DIFF 0, on top of the usual default-test pass.

# Extension: callees too (--deep --stk-filter-callees), r16v

Decision (Shaman, via parent, Dec 2 2026): widen the audit-only filter to callees under the same
conditions. Still audit only: the normal test and the counting rule are unchanged; a function
cleared with it must still pass the normal test (400 trials, DIFF 0) and keep >= 90% OK deep trials
after exclusions (tools/fixcheck.sh enforces this and logs every exclusion count in excluded.tsv).

## What changes
- The same code hook now runs on every instruction executed by either side (the function and all its
  callees), not only the function's own code.
- The checked window is narrower than in the r16o filter: from the current SP up to the SP at entry
  (exclusive), i.e. only frames built after entry (the function's own locals/saved registers and the
  frames of its callees), whose addresses depend on the compiler's frame layout. The harness-built
  argument frame and return address above the entry SP are identical on both sides and are no longer
  a reason to exclude. (A first try with the old window up to SS:FFFF also excluded reads of
  SS:FF8B..FF91, above the frame; the narrower window drops those.)
- An access through SS itself (sv == stack segment, e.g. a far pointer to a local) is never counted.

## Real case: x_5703_042b (r16u rewrite), 400 deep trials, budget 2M
Files: callees/x_5703_042b.{n,f}.{json,tl} (n = no filter, f = --stk-filter-callees; .tl = per-trial status).
| run | ok | DIFF | budget | excluded |
|---|---|---|---|---|
| no filter | 372 | 1 | 27 | - |
| --stk-filter-callees | 368 | 0 | 27 | 5 (were 4 ok, 1 DIFF) |
- Safety check: every non-excluded trial has the same status in both runs (0 mismatches).
- 368/400 = 92% OK >= 90% guard.
- The one DIFF (traced with tools/trialtrace.py TRIAL=-2 FROM=374): the callee f_5703_030a walks the
  far map grid through the random global pointer g_8995 = 9b12:xxxx and reads
  9b12:4dd5 = linear 0x9FEF5, which is SS:FEF5, inside the live frames (SP = FEE6 in the callee;
  entry SP = FEFC). The byte there is 04 in the original and 0B in ours, because Borland's frame
  (sub sp,2 + local) and Watcom's (push si) put different data at that address. The callee then takes
  a different branch (test es:[bx+0x121] on terrain entry 4 vs 0x0b) and writes a different value to
  g_92ca: the reported mem diff at 0x2d3ca. This read is logged by the filter as an exclusion.
- The other 4 excluded trials are the same kind: reads by callee code at 5703:0334..0400 (map walk in
  f_5703_030a: 'mov al, es:[bx+2]', 'mov al, es:[bx]', 'push word es:[bx+4]', 'mov ax, es:[bx-4]')
  through random far segments 95a5/909c/9beb that land on SS:FEE5..FEFB, all inside the frames below
  the entry SP. All are reads; no writes into the frame were seen.

## r16z: harness fixes and instruction budgets

- Budget: difftest.py's `--budget N` is one value handed to both emu.Run instances of a trial (the
  original and the C side), so the original and the C always get the same instruction budget. A
  trial is 'budget' only when BOTH sides run out; if only one does, it is a DIFF (err mismatch).
  Raising the budget therefore never lowers a bar: it turns budget trials into OK or DIFF.
- Budgets used: default test 150000 (unchanged default); deep test --budget 2000000 since r16 for
  slow callees (fixcheck DEEP_EXTRA); r16z: x_354f_1175 default test also run with --budget 2000000
  (its file loop does up to 65535 reads; at 150000 the original ran out where the faster C finished
  = a DIFF caused only by the budget). Every such run is logged in analysis/runs/ with its options.
- The 90% OK guard (stack-alias filter runs) is unchanged and counts budget and excluded trials as
  not OK.
- emu.py fix (r16z): unicorn reports a bogus instruction size for undecodable bytes; the alias hook
  read that many bytes (GBs, OOM) and perturbed the run. Clamped to 15 bytes. Exclusion decisions
  are made only from decoded instructions, as before.

### r16z part 7 budget/plant log
- x_2f6d_26bd: --budget 2000000 (both sides) tried deep: 309 OK / 11 DIFF (only the original ran
  out) -> not used; the header now plants d9097=30 (record count) instead, both default budgets.
- x_2786_1efc: --budget 2000000 (both sides) default: 230 OK / 1 DIFF -> parked, not counted.
- x_354f_1175: deep --budget 2000000 (both sides): 313 OK / 50 DIFF (real AL leak, fixed, re-run).
- x_3ce8_17c7: deep --budget 2000000 with the callee filter: 213 OK / 0 DIFF / 3 excl / 400 -> fails
  the 90% guard; not counted.

### r16z part 8: randomized plants
- --plant values may be ranges LO-HI (hex), drawn per trial from the trial RNG; fixed values are no
  longer used for counted functions. x_375a_1196: d47fa=0-ff0,d47fc=2410. x_2f6d_26bd: d9097=0-40
  (+ --budget 2000000 both sides) -> 4 DIFF, demoted. x_354f_1175: --budget 2000000 both sides,
  default and deep (fixcheck r16zY).

### r16z part 11: documented exception - fixed code addresses in plants
- Owner decision (2026-12-02 11:27 ET): the random-range rule applies to data values. A pointer to
  code whose only realistic value in the real game is a fixed routine address is program state, and
  may be planted with that fixed address, provided every data-like value (counts, sizes, offsets)
  stays randomized. Still counted only if it also passes the demo game test.
- Used for x_5176_029f: d8516 (atexit count) = random 0..3; atexit entries d9418/d941c/d9420 and
  exit vectors d861a/d861e/d8622 = 1000:08a5 (the RTL dummy routine, the value in the image).

### r16z part 13: game-test timing variant proven for x_2786_0345
- With x_2786_0345 the demo test showed 15/16: reference screen f03194d6dd (village, frame ~130)
  replaced by f2f583afd3 in all 3 runs (r16zB, r16zB2, r16zD under CPU load); without it 16/16.
  The two frames differ only in the walking-unit area (bbox x 170-221, y 126-151).
- Proof that this is timing, not content: the ORIGINAL STRONG.EXE (unmodified, hash-checked copy)
  run with DOSBox cycles=fixed 9000 instead of 10000 (tools/run_dosbox.sh SKS_CYCLES, new option,
  default unchanged) shows f2f583afd3 at frame 132, held 3 grabs, pixel-identical to the frame of
  the r16zB run, and is likewise 15/16 with only f03194d6dd missing (runs/cyc_9000). At cycles
  11000 the original shows f03194d6dd (16/16, runs/cyc_11000). So the variant is an animation
  phase the original itself produces when its instruction timing shifts; every other reference
  screen matches in order. Owner rule (11:48 ET): proven -> counted.
- Acceptance for builds containing x_2786_0345: demo_cmp 16/16, or 15/16 where the only missing
  screen is f03194d6dd and f2f583afd3 is present in its place.

### r16z part 13: --deep self-modification check fixed
- The --deep check "the original's 64K code window must be unchanged after the run" compared that
  window with the pristine image. For code segments whose 64K window reaches regions the trial
  itself randomizes (the pointer region at 0x80000, deep-randomized data segments), every trial was
  wrongly classed as self-modifying ('budget'), e.g. 663c:215a deep 0 OK / 400 budget. It now
  compares with the trial's own starting bytes (the emulator works on a copy, so a real rewrite is
  still caught). This only turns wrongly excluded trials into compared ones; no bar lowered. The 22
  counted functions whose window is affected (analysis/runs/deepwin_affected_r16z.txt: 03aa x3,
  663c x18, 6c74_0b40) are re-run deep under the fixed check (audit_r16z_deepwin.jsonl); any DIFF
  -> demoted.
  Result (12:00 ET): 21 of 22 clean (DIFF 0; two with 4-5 budget trials, all >= 98% OK);
  x_663c_01bb 396 OK / 4 DIFF (a record word passed to f_1379_0043 differs, 0xa5a5 vs 0x00ff) ->
  demoted.
- Game tests after this: r16zE (manifest still containing x_663c_01bb, run under 2 background
  difftest jobs) 15/16 with a third village-frame variant 020ebdadb6 at frame 130 (neither
  f03194d6dd nor f2f583afd3) -> NOT accepted. r16zG with the current manifest (01bb removed;
  x_2786_0345, x_663c_215a, x_2463_016c in) 16/16 straight, so the current count does not rely on
  the 15/16 rule.

### r16z part 14: budget / plant log (all raises identical for the original and the C)
- x_5176_0a81: --budget 2000000, default + deep (fixcheck r16zJ). At the default budget 157 trials
  ran out on both sides (DOS exit path); no acceptance bar changed.
- x_354f_0664: --budget 2000000, default + deep (fixcheck r16zL); default budget gave one-sided
  'budget' only (the C slower on huge n before the SI/DI fix).
- x_3ce8_22b3: --budget 5000000, default + deep (fixcheck r16zK). At 2M the original (slower per
  record) still ran out on ~54k-record trials while the C finished -> a one-sided DIFF; at 5M both
  finish (default 400/0, deep 361/0/39 both-sided budget).
- x_663c_01bb: --budget 6000000 for the deep filter audit (stk_rerun, 397 OK / 3 stack-alias
  excluded / 0 DIFF, guard 99%) and the formal fixcheck r16zM (default + deep --stk-filter-callees).
  At 2M one trial ran out on the original's side only (~63k records).
- x_488d_000e: --budget 2000000 tried: 309 OK / 15 DIFF (one-sided, original O(n^2) slower) ->
  parked, not counted.
- x_6c74_0000: deep --budget 20000000 (--plant d90e6=1-8): 0 OK / 400 both-sided budget -> parked.
- x_2463_016c: --plant p0=3a00-3aff (path's first word = random character + ':'), randomized.

### r16z part 15: DX / carry-flag compare, register-convention 0403 helpers
- New opt-in difftest options (both sides, identical): `--cmp-dxcf` adds DX and CF at return to
  the compared registers, `--cmp-dx` DX only, `--cmp-regs` BX, CX and ES (for register-convention
  routines whose callers keep using them). emu.call now records cf/bx/cx/es. Default runs unchanged.
- Mutation check: x_0403_0782 with its `stc` made `clc` -> 154 OK / 46 DIFF ('cf' 1 vs 0), so the
  CF compare is live.
- Near-function harness fix: the hlt that emu.call writes at seg:code_end as the near return was
  seen as a memory difference (orig segment) and, under --deep, as self-modification (scratch
  copy). Both harness bytes are reset to the trial's starting bytes before the compare; nothing
  else is excluded. (No near function was counted before this.)
- Audit (tools/dxcf_audit.py, strict caller scan as retwidth.py, +CF reads incl. pushf/lahf):
  inherited retwidth.py bug fixed here (branch targets masked to 16 bits, wrong above linear 64K);
  DL-then-DH byte writes and `xor/sub dx,dx` now count as overwrites (were false DX reads).
  v1: 49 counted functions with DX-reading callers, 0 with CF; v2 (fixed): 33 with DX
  (analysis/runs/dxcf_audit_r16z_v2.tsv), and CF only for x_0403_0782 (pushf after the call).
- Re-test of the 49 (v1) with --cmp-dxcf (analysis/runs/dxcf_def_r16z.jsonl, deep
  dxcf_deep_r16z.jsonl): DX diffs only in 9 functions that v2 shows have no real DX reader (sites
  checked by hand: e.g. `mov dl,[bp+6]; mov dh,0; cmp ax,dx`, `xor dx,dx; div bx`); CF diffs only in
  functions with no CF-reading caller. The 5 failing on CF that still have DX readers re-run with
  --cmp-dx default + deep (dx_only_*_r16z.jsonl): all DIFF 0. -> no demotions.
- Limitation: the scan stops at a caller's own ret, so a caller passing DX/CF straight back to its
  caller is not followed (Borland C callers do not do this; register-convention asm could).
- Counted: x_0403_07aa (header paragraphs, DX + CF), x_0403_0782 (free paragraphs, AX + CF, sets
  ES) with --cmp-dxcf --cmp-regs, default + deep (fixcheck r16zQ) 400/0 each.
- Note: these two (like the other 5 counted resident functions, 03aa) are resident code; the
  hybrid builder only patches overlay functions, so the game test (r16zQ 16/16) does not execute
  their C. Their evidence is the difftests only.
- x_488d_000e deep with the realistic plant: 345 OK / 2 DIFF / 53 budget (trace argument to
  f_488d_0000 0 vs 248, plus memory) -> back to src/manual_wip, not counted.
- Deep --cmp-dxcf re-test of the 49 also showed 3 functions failing on the *trace* (not DX/CF):
  x_3247_1c16, x_375a_10ac, x_52b3_12b7 - the registers at an int 66h inside a callee differ.
  Re-run as fixcheck r16zS with the callee stack-alias filter: 0 trials excluded, still DIFF
  (197/68/135, 211/15/174, 206/58/136) -> **demoted** (analysis/demoted.tsv, sources to
  src/manual_wip). All other DX/CF diffs: see above, no real reader -> kept.
- Counted: x_4a95_0530 (order records of a side to (key, y) via f_4a95_028d modes 2/1/0),
  fixcheck r16zR default 361/0/39, deep 302/0/98 (both-sided budget), cov 97%. Game test r16zR
  16/16.

### r16z part 16: resident patching, difftest-only bucket, plants
- Difftest-only bucket (analysis/difftest_only.txt), not counted. Resident functions enter the game
  build through tools/patch_resident.py (in place, MZ relocations rewritten). Game test r16zU 16/16
  with 6 in; negative controls 03aa_0266 -> retf 7/16 and 0403_07aa -> ret 0/16 (the patched code
  runs). Game test r16zX (integrated) 16/16. x_0403_0782 does not fit (40 > 28 bytes) -> bucket.
- Plant log: x_59bd_108a `--plant d9097=1-8,d908e=0,d9090=8000,d899f=2-1f,d899d=0-7` + record x/y
  of records 0-7 at phys 80000+i*37h (x 0-1f, y 0-7). The fixed g_908e (heap block at the harness's
  pointer-data area) is a documented fixed-address exception; count/cell/coordinates random. Deep
  187 OK / 5 DIFF -> not counted.
  x_5236_04ec `--plant d9264=8000,d9262=80f0,a80000=10,a80002=0-1,a80100=20,a80102=0-1,
  a80300=40,a80302=0-1,a80700=80,a80702=0-1,r0=1-7f0,r1=0` (fixed 4-block heap layout, random
  owners and size) -> deep 332 / 55 DIFF -> not counted. No budgets raised this part.

### r16z part 15 (the export, approved 18:09 ET 2026-12-02): required plants
- Rule: a --plant entry with a leading `!` is a required plant: applied in every trial instead of
  70%. Its value must still be randomised over a realistic range or choice; difftest refuses a
  required plant with a single value (exits with an error). No code-image write block was added.
  Non-required plants behave exactly as before (same random stream use).
- Why: for pool/heap pointers a skipped plant leaves a random segment, so the original's writes
  can land on its own emulated code and crash, while the C (at F800) does not - a harness
  artefact, not a behaviour difference.
- Functions using required plants:
  - x_5ed7_733c (node-pool list linking): `!d90b6=1-12` (pool node count), `!d90bc=0-30` (pool
    offset), `!d90be=9000-9c00` (pool segment: free memory above the image, 0x88130, and below the
    harness stack at 9000:E000). Screen b44: default 400/0/0, deep 333/0/67, cov 97.9%;
    fixcheck f61 pass.

### r16z part 16: budget raise for x_20bf_028c; key-set feed for x_5520_03bd
- x_20bf_028c (font glyph draw): --budget 8000000 on BOTH sides, default and deep (fixcheck f62:
  DIFFTEST_EXTRA and DEEP_EXTRA both "--budget 8000000"). At the default 2M budget the C ran out on
  glyphs up to 255x255 (random font) while the original finished. With the raise: default 400/0/0
  (cov 61.2%), deep 394/0/6 (cov 97.7%). Plant d0430=a000 (screen segment, as x_1ed2_10c7).
- x_5520_03bd (cursor-key handler): new audit option --key-set V|W|...: each trial feeds int 16h a
  random sequence of 0-12 keys drawn from the set, the same for both sides (own RNG, trial data
  unchanged). Set = the 22 cursor/NumLock/letter codes the function switches on plus Enter, Esc,
  'a', space. Coverage 22% -> default 94.2% / deep 92.7%; default 400/0/0, deep 309/0/91; fixcheck
  f63 pass.
- Game tests for this batch (x_20bf_028c, x_5520_03bd added): g31/g32/g33 each 15/16 with only
  f03194d6dd missing and the proven original-EXE variant f2f583afd3 in its place (part 13 rule);
  accepted. (Earlier g27's 020ebdadb6 variant is NOT a proven variant; x_2d89_0472 was kept on g28
  and g29 16/16 instead.)

### r16z part 17: more required-plant users (rule of part 15)
- x_488d_190b (side removal hand-over): `!d9097=1-6` (record count), `!d908e=0-20` / `!d9090=9000|9100`
  (record pool), `!d8999=f8-120` (table count), `!d8995=0-30` / `!d8997=9200|9300` (9-byte table).
  Non-required: side p 0-7, side count 1-8, pool fills. Without them the random counts/segments sent
  the 0xff writes over the emulated code (both sides then ran wild; 2 default DIFFs). Screen
  b49: default 400/0/0, deep 400/0/0 (cov 98.2%); fixcheck f64 pass.
- x_488d_1bff (unit status check): `!d9097=1-4`, `!d908e=0|1`, `!d9090=9000|9100`; plus word plants
  on records 0-4 of both pools (+0x14 flag word 1|3|0, +0x18 byte 0|0|1) so the rec[0x18]==0 branch is
  reached (covcheck c21 had shown it unreached). Screen b50: default 400/0/0 (cov 74.1%), deep
  387/0/13 (cov 100%); fixcheck f64 pass.
- Game test g34 (both in): 15/16 with f2f583afd3 in place of f03194d6dd (part 13 rule; the shift is
  from x_20bf_028c, side check part 30 of PROGRESS.md). Accepted.

### r16z part 18: x_20bf_028c timing restored, budget raise dropped
- The three row/pixel loops are now the original's own instruction bytes inline (same bp frame,
  SI/DI as the original), so the C takes the original's time per pixel. Re-verified at the
  DEFAULT budget (no raise): screen b52 default 389/0/11, deep 383/0/17; fixcheck f65 pass. The
  part 16 budget raise is no longer used for this function.
- Game test g35 with the full manifest: 16/16 (village frame f03194d6dd back), so the baseline is
  16/16 again and the part 13 15/16 allowance is not needed for the current build.

### r16z part 19: required-plant users x_3aff_010c, x_456d_2e4c
- x_3aff_010c (node-list debug dump): `!d47fa=0|10|40`, `!d47fc=9000|9100`, `!d47f6=0|10|40`,
  `!d47f8=9000|9100` (list heads in free memory), pools zero-filled, planted chain words at 9000:0010
  / 9000:0040 (next 0|40, 0|60; prev 10|0) and random node payload words. b53 default 390/0/10,
  deep 398/0/2, cov 95.3%; fixcheck f66 pass.
- x_456d_2e4c (cell mark + record move-off): `!d9097=1-6`, `!d908e=0-20`, `!d9090=9000|9100`,
  `!d8a09=0-100`, `!d8a0b=8820|8900` (map table kept below the harness stack at 9000:E000 for any
  y*0x128 wrap); x/y choices include the fill words (0, 101, 202, 303, 505) so records match.
  b54 default 399/0/1, deep 398/0/2, cov 96.2%; fixcheck f67 pass.
- Game test g36 with both: 16/16.

## Part 20 (r16z, 2026-12-02 ~19:50 ET): trace flag cleared after the first single-step trap
- Request: clear TF in every trial's initial FLAGS. Finding: emu.Run.call already starts every trial
  with FLAGS 0x0202, so TF is clear at entry. In x_5c75_1f25 trial 181, TF is set later: a random far
  pointer leads into an IRET at 0x85d09 (random pool memory), which pops random stack words into FLAGS.
  After that, each instruction raised int 1, and the trace counted instructions (31425 vs 31427).
- Change (tools/emu.py, both sides, every trial): on int 1 the event is still recorded, then TF is
  cleared. So TF can't stay set; the real game never runs single-stepped. EMU_KEEP_TF=1 restores
  the old behaviour.
- Spot check with the change (default / deep, 400 trials each), all DIFF 0:
  x_3aff_010c 390/0/10, 398/0/2; x_456d_2b9e 400/0/0, 381/0/19; x_488d_190b 400/0/0, 400/0/0;
  x_5520_03bd 400/0/0, 309/0/91 (same numbers as before the change).

## Part 21 (r16z, 2026-12-02 ~19:57 ET): caller return-address reads (x_2b98_0d82, x_5c75_1f25)
- Can the C run at the original's segment? Not feasible. The C is larger than the original and the
  original's 64K segment window is full of other image code that the function calls. Also, the
  return IP inside the function would still differ, so the pushed return address would differ anyway.
- x_2b98_0d82 deep trial 289 (tools/firstdiv.py-style trace from f_0000_0295; logs analysis/runs/tt_0d82d.txt):
  f_0000_0295 subtracts 0x10 from DGROUP word 0x7c4 (random) and calls through cs:[0x268]. That
  pointer leads into random code (4d81:3, then a near call into the middle of an instruction at
  0x5d346). The first 22 instructions are identical on both sides. The first difference is
  [bp+0xc] = the return IP the fatal call pushed (0de0 orig vs 1ebc C), then [bp+0xe] = its CS
  (3b98 vs f800). Everything after follows from those two words. So the sole divergence is the caller's return address, CS
  and IP, not CS alone (the condition approved at 19:44 ET named CS). NOT counted until confirmed.
- x_5c75_1f25 (after part 20) default trial 245: 3 DIFFs (memory). The first divergence outside own code
  (tools/firstdiv.py) is at 0x8ed8b in random pool code: a pop sequence loads BX = the function's own
  return-address CS (6c75 orig vs f800 C). All other registers are equal. Same class (caller CS read
  by random code); not a C error. NOT counted: needs the general rule approved.

## Part 22 (r16z, 2026-12-02 ~20:15 ET): narrow return-address exclusion (difftest --ret-filter, audit only)
- Rule (approved 20:07 ET). A DIFF trial is excluded (counted as not-OK; the same >=90% OK guard as
  --stk-filter applies, in fixcheck.sh) only when all three checks pass:
  (a) Re-running the same trial (same RNG state), with every instruction recorded outside own code
  (the original's extent and the F800 scratch window), both sides agree on address, bytes and all
  registers (AX BX CX DX SI DI ES SP BP DS SS) up to the first divergence. That divergence is at the
  same instruction on both sides.
  (b) The previous instruction reads the stack (pop/popa/iret/retf/les/lds, or an operand through
  BP/SP/SS without an ES/DS/CS override). Every register that differs holds the function's own code
  address: CS (original LB+seg vs C F800) or a return IP (inside the original's extent vs inside
  the C code).
  (c) That stack-reading instruction is in the random pointer-data region (random bytes in every
  trial), or outside every known function's instructions (fnextent over all functions in
  status_r15.tsv). If it is a known function instruction, the trial is kept as a DIFF.
- Each checked trial is logged with its reason in analysis/stkfilter/retaddr.tsv
  (excluded / kept-DIFF).
- x_5c75_1f25: default 385 OK / 0 DIFF / 12 budget / 3 retaddr (96% OK); deep 397/0/3/0. The 3
  excluded trials: "i=651 read 8ed8b popaw (random pointer-data region) -> bx=6c75/f800 (CS)"
  and twice "i=580 read 85d10 popaw (random region) -> CS 6c75/f800 and return IP 2061/21be".
  This matches the part 21 trace (trial 245). fixcheck f76 passed.
- x_2b98_0d82: NOT counted. Deep trial 289 is kept as a DIFF by check (c): the stack read at 5d361
  is an instruction boundary of a known function (the random far call through cs:[0x268] in
  f_0000_0295 lands in real code via a misaligned near call), so the rule as written does not prove
  it is random code. Its guard also fails anyway: default 200/0/200 and deep 241/1/158 are below
  90% OK because of budget-outs.

## Part 23 (r16z, 2026-12-02 ~20:47 ET): plants and budget for x_58f5_011e
- d015b=fbf2-fef0 (random): the far timer pointer at DGROUP 0x15b points inside the function's own
  local buffer (harness stack 9000:fbf2-fef0), so the wait loop ends when the faded buffer
  changes. d015d=9000 is fixed: the harness stack segment, documented exception (the pointer must
  point at the frame). Without the plant the timer never changes and every trial runs out of
  budget. --budget 1000000 on both sides (analysis/runs/budget_raises.log).

### r16z part 24: variant-frame check uses demo_cmp's pixel hash
- The part 13 variant check must hash decoded RGB pixels (as tools/demo_cmp.py does), not PNG file
  bytes. build-notes/varchk.py does that. With it, g46/g47/g48 (builds with x_2786_03a6) show
  f2f583afd3 at frame 129-130 in place of f03194d6dd; g49 (x_1ed2_0098) and g50 (x_2463_2d9e) are 16/16.

### Continuation part 1 (2026-12-08): x_2d89_1558 (big map renderer) plants, budget, deep stack-alias audit
- Header: `--budget 9000000 --plant !d0448=a000|a800,!d0430=a000|a800` (both sides, default
  and deep). The function legitimately executes ~1.1M instructions per trial (48x105 cells),
  so the default 150k budget is far too low; 9M on both sides (analysis/runs/budget_raises.log).
- Required plants per the part 15 rule: g_0448/g_0430 are the screen segments (pristine
  a000, as planted for x_1ed2_10c7 / x_20bf_028c). Without them, default trial 5 (randglob)
  sets g_0448 = 9500 and the draw's stosw at 1e00:06a7 overwrites the draw callee's own
  saved-DI slot at phys 9fe6a with f2f2; the original then runs wild past 9M instructions
  while the C (different stack layout) completes -- the part 15 harness artefact, not a
  behaviour difference.
- Deep gate run with --stk-filter-callees (audit): 394 OK / 0 DIFF / 3 budget / 3 stkalias
  (98.5% OK, guard passes). The 3 excluded deep trials are the plane-pointer form of the
  same artefact: deep-randomised plane segment g_8a07 = 9ea7 makes the function's own
  es: loads read the live stack (phys 9fe5e is both plane data and stack), whose bytes are
  compiler-layout dependent. First such trial: deep 121 (mem diff at adb86 traced to the
  1e00:06a7 draw of cell row 22 col 29 reading plane bytes out of the stack range).

### Continuation part 2 (2026-12-09): x_2f6d_1db1 budget raise; deep stack-garbage class, filter gate unrunnable here
- Header: `--budget 50000000` on both sides, default and deep (analysis/runs/budget_raises.log).
  The function legitimately executes long record-count loops plus f_2f6d_1a2f scans with real
  callees in deep mode: at the default 150k budget the original caps mid-loop while the
  candidate finishes (147,385 instructions on one such trial); at 3M one trial still caps on
  the candidate side, so 50M like x_2d89_0255 / x_2d89_113d.
- Deep at 50M: 379 OK / 4 DIFF / 17 budget. The 4 DIFFs are the caller-stack-garbage class:
  for trial 19 (args [10, 128]) a full final-memory comparison shows the record table and
  every global byte-identical between the runs; the only differences are stack leftovers in
  phys 0x9fed6-0x9fef6. The first divergent trace event (2224) is an f_1379_0043 call deep
  inside a callee chain whose argument came from a caller-stack slot holding the planted
  0x5a5a sentinel on the original side vs 0 on the candidate side (candidate frame is deeper
  than the original's sub sp,8 frame, so the garbage under the chains differs).
- Disposition: parked (PROGRESS part 69). The --stk-filter-callees gate that covers
  this class cannot complete on this VM at the 50M budget: the 400-trial manual_one run hit
  its 900 s cap with no result, and a direct 60-trial difftest run produced no output within
  1400 s. Same environment limitation as the x_3247_2301 --ret-filter OOM (part 62).
