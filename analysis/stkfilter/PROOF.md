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
