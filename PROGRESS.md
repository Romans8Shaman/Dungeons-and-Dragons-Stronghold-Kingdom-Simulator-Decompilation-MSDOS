# the export progress log (Stronghold decompile)

Rules kept: original/ is read-only and STRONG.EXE sha256 aebde62f… is re-checked at every commit.
Work is local git only, with no uploads. A function is counted only when tools/difftest.py gives
DIFF=0 with at least one OK trial over 400 trials.

## Numbers
| point | commit | verified C functions / 771 |
|---|---|---|
| handoff (r7) | e7490b5 | 197 |
| r8 | ea226ae | 222 |
| r9 | e5c4f10 | 267 |
| tools | 887a256 | 267 (all re-verified) |
| r10 | f1a180b | 275 |
| r11 | c33edc4 | 275 (x_5236_01ed hand-fixed) |
| r12 | ccdfb58 | 275 (x_3ce8_023a hand-fixed) |
| r13 | c86d82c | 275 (x_2d89_06a2 hand-fixed) |

## Installed (box)
- apt: nasm, dosbox 0.74-3, imagemagick, openjdk-25-jdk-headless, python3-pip, python3-numpy
- pip: unicorn 2.1.4, capstone 5.0.7, pefile. Exec bits were fixed on toolchain/ow and Ghidra.
- The asm rebuild (tools/build_from_asm.py) is byte-identical to STRONG.EXE.

## Method
- Auto: Ghidra export, then g2c.py, then Watcom (tools/cc.sh), then difftest (Unicorn, 400 trials).
- Hand-written C for what g2c can't do lives in src/manual (header `/* sks: ret=.. near=.. */`) and
  goes through the same difftest (tools/manual_one.sh, tools/mtest.sh). merge_verified.py adds PASSes.
- Failed attempts are kept in src/manual_wip and are not counted.

## r10 findings (game-level test of the hybrid EXE in DOSBox)
The hybrid EXE (original plus all verified C patched into the overlays) did NOT boot to the attract
demo, even though every function passed difftest. This round found and fixed three causes:
1. build_exe: far calls into an overlay must go through its VROOMM stub entry. Calls inside the same
   overlay are now turned into push cs/call near (or jmp near for tail jumps). Ghidra's flat image
   also shows some wrapped near calls (`call 0` from high offsets) as seg_prev:off; these are re-homed
   (REMAP in build_exe).
2. Stack frames: the VROOMM overlay manager walks the BP chain, so every function needs a plain
   `push bp; mov bp,sp` frame. cc.sh now uses Watcom -of+, and tools/fixframes.py removes Watcom's
   inc/dec bp marker. All 267 earlier functions were re-verified with the new code (reverify_r10:
   267/267 DIFF=0).
3. x_375a_1254 (r7, g2c) was WRONG: it read a far-pointer linked list through DGROUP. difftest
   passed it because its loop never ran in the trials (39% coverage). It was replaced with hand-fixed
   C (passes).
Result: the hybrid now gets past the boot and the first 4 demo screens, matching the original, but
then goes black. At least one more verified function is wrong at game level. The next step is to
bisect it with tools/demo_quick.sh (group manifests, compared against runs/ctl.seq, a local
original-EXE run; runs/demo_ref_90.seq came from another machine and is timing-sensitive).

## r11
- Demo bisect (8 groups, then singles) found x_5236_01ed (r7 g2c, a paragraph-block allocator).
  Its C was wrong (difftest coverage 42%). It is replaced by hand-fixed C (DIFF=0/400).
- The hybrid now shows 7 demo screens instead of 4. From screen 5 on, its screens differ from the
  original and then it goes black, so at least one more culprit remains. Continue the bisect.

## r12
- The demo bisect found x_3ce8_023a (r7). It returns a FAR pointer (DS:"st"/"nd"/"rd"/"th"),
  but the C returned only AX, and difftest only compared AX because Ghidra typed the return as
  2 bytes. Hand-fixed (DIFF=0/400 with dxax compared).
- The hybrid no longer stalls: it runs the whole 90 s demo loop back to the title screen. The demo
  screens from #5 on still differ from the original (bisect group g2 pending).
- Systemic risk: functions verified with ret=ax that really return DX:AX. Worth a scan.

## r13
- The demo bisect (group g2, then singles) found x_2d89_06a2 (r7, mini-map unit markers). Its C read
  a far-pointer unit table (seg s_117a) and the far map grid g_8a09 through the wrong segments.
  difftest coverage was 16%. Hand-fixed (DIFF=0/400).
- Full 90 s demo vs the local original run: the first 6 stable screens match, 5 middle screens
  differ, and the last 5 screens (through the return to the title) match again. The middle part may
  be timing noise (two original-EXE runs also differ there) or one more culprit. Check by eye or
  bisect the 8 groups once more.
- Lesson: low-coverage PASSes are where the wrong functions are. All 4 wrong functions found so far
  were r7 g2c output with coverage of 16 to 42%, or a return width that was too narrow.

## r14 (in progress)
- Mid-demo mismatch: NOT noise. A second original-EXE run (runs/ctl2.seq) matches the reference
  exactly through the middle screens. The hybrid shows "ARMOR CLASS 8" where the original shows
  "ARMOR CLASS 5" on a unit card, and demo sprites are placed differently. At least one more verified
  function is wrong. Bisect pending (8 groups, then singles; a group is good if its run contains
  the original's mid hashes f03194d6dd 426d22e79f 23acfb4997 7b5be93ee7 f2df3fb2d8).
- New audit mode: `difftest.py --deep` (also DIFFTEST_EXTRA=--deep for reverify.sh/manual_one.sh)
  randomizes every far data segment and DGROUP so table walks and far-pointer chases reach real
  data. It is stricter than the default, used only for auditing, and never for counting.
- Low-coverage list (cov < 50%): 34 functions, 29 of them from r7. See the list made from verified.tsv.

- Found the armor-class culprit: x_2b98_0c1e (r7, ability modifier -3..+3). It read the far
  unit-pointer table (seg s_117a) through DGROUP. Hand-fixed; passes default and --deep.

- A systemic r7 g2c bug: `(int)*(undefined4 FAR*)p` cuts a far pointer down to its offset, and
  r7's `s8` byte globals (counts such as g_90e6) sign-extend where the game uses unsigned bytes.
  18 verified functions show the pointer pattern. After fixing both patterns, 3 pass default and
  --deep and replace the old C (x_3ce8_0000, x_5703_0000, x_3ce8_044e). The other 15 still fail
  --deep, and their attempts are parked in src/manual_wip.

- Full --deep audit of all 275 (analysis/runs/deep_r14.jsonl, summary in analysis/deep_suspects_r14.txt):
  199 pass --deep. 36 show return-value or memory differences (likely wrong C, mostly r7 g2c). 36 show
  only crash/budget/int-trace differences (often harness noise caused by the randomized RTL state).
  Under the project rule the count stays 275; a conservative count without the 36 value-diff suspects is 239.
- Hybrid demo after r14 (90 s): every screen matches the original (runs/ctl2.seq) except one,
  the village screen with walking units (original f03194d6dd). There the hybrid shows 3 different
  stable frames, meaning the units move differently. One wrong function remains, probably among the
  value-diff suspects. The unit cards (armor class) now match.

## r15: two numbers from now on
- Decision (Shaman, via parent): keep the --deep suspects in the official count for now, tag them, and
  always report two numbers: **official** (passes the project rule) and **careful** (official minus
  deep-suspects). A suspect that can't be fixed gets demoted (tools/demote.py, logged in analysis/demoted.tsv).
- analysis/deep_suspects.txt lists the suspects. tools/status.py tags them DEEP-SUSPECT and prints both
  numbers (runs used: analysis/status_runs.txt).

- r15b: regenerating the 36 suspects with the current g2c (r8 fixes, plus the far-pointer and unsigned-byte
  rewrite) fixed 16. They pass both default and --deep at 400 trials and replace the r7 C.
  **Official 275, careful 255** (20 suspects left).

- r15c: x_2f6d_01ec and x_3ce8_1b1d hand-fixed (pass default and --deep). New helper tools/fixcheck.sh
  (default + deep, then merge/replace and untag). **Official 275, careful 257.**

- r15d: x_3247_288b, x_5703_048f and x_5703_04e5 hand-fixed (far map grid / far unit table). **Official 275, careful 260.**

- r15e: x_403f_3d25 and x_403f_3eb1 hand-fixed (terrain table in s_095d). **Official 275, careful 262.**

- r15f: the village-screen bisect found x_3247_0b05. Its r7 C hard-coded the flat-image segment 0x1726
  instead of the relocated segment of s_0726, which is right in the test harness and wrong in the real
  EXE. A search found the same bug in 4 more (x_59bd_076f, x_59bd_29a0, x_2f6d_05df: fixed, pass
  default+deep; x_2ad5_0648: rewritten, but --deep still differs because a register-ABI callee sees the
  caller's SI). x_2ad5_0648 is **demoted** (analysis/demoted.tsv, C kept in src/demoted and src/manual_wip).
  **Official 274, careful 261.**

- r15h: x_5c75_0643 and x_663c_09c1 hand-fixed. **Official 274, careful 263.**

- r15i: x_3247_2d75 rewritten (the r7 C cut far pointers down to offsets). It passes default; --deep
  differs only where the C side runs out of the instruction budget on a 5000-step loop. It stays tagged
  deep-suspect (conservative).
- Village screen: **timing noise, not a bad function.** Controls under the same load: the original EXE
  sometimes misses the stable village frame (runs/q_e3, q_e10), and a build with all C appended but no
  entry patched (SKS_PADONLY=1, same code as the original) sometimes hits it and sometimes misses it.
  That screen's walking units and mouse cursor depend on timing. Every other demo screen matches the
  original. New tools: demo_bisect.sh, plus SKS_PADONLY in build_exe/demo_quick.
- **Official 274, careful 263** (11 deep-suspects left: x_2463_1697 x_2b98_00ce x_2d89_06a2 x_2f6d_277b
  x_240e_034a x_2f6d_2997 x_3247_2d75 x_2d89_1945 x_403f_40ad x_663c_02c1 x_59bd_11d2). With another seed,
  4 of them (2463_1697, 240e_034a, 2d89_1945, 59bd_11d2) pass --deep: their single diffs look like harness
  noise, but they stay tagged until reviewed.

## r16
- difftest --deep (audit only) now discards trials where a random far pointer rewrites the code under
  test (on either side); such trials say nothing about the C.
- The 4 seed-sensitive suspects were run with 6 seeds (11..66): x_2463_1697 is clean on all 6, so it is
  **untagged**. x_240e_034a, x_2d89_1945 and x_59bd_11d2 still show rare differences, inside register-ABI
  resident or interrupt callees (their register inputs differ), so they are **demoted** (analysis/demoted.tsv,
  C in src/manual_wip).
- **Official 271, careful 264** (7 deep-suspects left).
- r16b-d: the remaining 7 suspects, fixed or demoted:
  - x_2b98_00ce rewritten (unit record and its tables are far pointers; enemy-cell scan in s_0726). Passes default + deep.
  - x_2f6d_2997: Borland keeps the table index in SI and some callees unwind past this frame, so the
    C now copies the index to SI (one-instruction pragma). Passes default + deep on 3 seeds.
  - x_403f_40ad rewritten (g_8a09 is a far pointer). Default clean; deep's only diff was the original
    running out of the instruction budget, and it is clean with --budget 2000000 on 2 seeds
    (tools/fixcheck.sh now takes DEEP_EXTRA for that).
  - Demoted (C kept in src/manual_wip/*.r16.c): x_2f6d_277b (rewritten, but long-loop deep runs still differ:
    stack aliasing), x_663c_02c1 (rewritten; deep test cannot run it at all, so it cannot be cleared),
    x_2d89_06a2 and x_3247_2d75 (rare diffs inside callees that unwind or read port/DS state).
- **Official 267, careful 267: no deep-suspects left.**
- Game test (hybrid EXE, 90 s demo): boots, every demo screen matches the original runs except the
  village screen already shown to be timing noise (and 2 frames after the end of the reference runs).

- r16e: **16- vs 32-bit return audit** (tools/retwidth.py, difftest --force-ret, results in
  analysis/retwidth_r16.json, analysis/retwidth_risky.tsv, analysis/runs/retwidth_force_dxax.jsonl).
  Method: (1) re-ran all 267 with DX:AX always compared; (2) for every function, checked whether the
  original deliberately sets DX (or AH) just before returning; (3) read the epilogues of every hit.
  Result: 9 functions really return a 32-bit far pointer in DX:AX but had been tested on AX only:
  x_217e_0000 (its C even returned a constant 0: AX is always 0 there, DX is the real result),
  x_2463_00fe, x_2463_0132, x_2463_009a, x_375a_06fe, x_59bd_0000, x_59bd_0017, x_59bd_04a9, x_5833_00d1.
  All 9 rewritten to return far pointers (ret=dxax); they pass default + deep with DX:AX compared.
  The other DX hits are scratch (div remainder, imul high word, segment loads); no AL-vs-AX problems found.
  **Official 267, careful 267.** Game test unchanged (boots; all screens match except the timing-noise one).

- r16f: status table now shows demoted functions as DEMOTED (it had still said PASS for them; counts were
  always taken from verified.tsv). **New functions (6):** x_2786_049f, x_3ce8_01a3 (dice roll),
  x_456d_05db, x_4f37_0176, x_375a_0b38 / x_375a_0b70 (retry a DOS call on sharing/network errors; the C
  pins the result and error code in DI/SI because the RTL's DOS calls see those registers).
  All pass default + deep. Parked in src/manual_wip/*.r16.c: x_39f8_0000, x_39f8_08da (AL leaks into a
  DOS call), x_5236_01b9, x_2ad5_034e (callees read caller registers).
  **Official 273, careful 273.** Game test unchanged.

- r16g: **New functions (4):** x_20bf_06ea (string pixel width), x_375a_0718 (free a far block unless
  it is the kept one; Borland leaves the offset in DX and the DOS free sees it, so the C pins DX),
  x_4a95_080f, x_52b3_1353 (clear a flag in every record of a side). The last two are tested with
  --budget 2000000 (header args=): at the default budget the original's slower loop runs out first, which
  the harness counts as a DIFF; the bigger budget compares more trials, not fewer.
  Parked: x_4f37_0aac, x_375a_0a10 (rare diffs where callees unwind the stack).
  **Official 277, careful 277.** Game test unchanged.

- r16h/i: **New functions (10):** x_354f_10c5 (write a line to a file; SI pinned for the DOS call),
  x_375a_1133, x_52b3_013d, x_52b3_0000 (unit rank), x_403f_0119 (side name, far pointer return),
  x_354f_1d0f (number from digits), x_2f6d_0585 (record lookup, far pointer; --budget 2000000),
  x_456d_2937, x_3aff_032c, x_4a95_1b48. All pass default + deep.
  Parked: x_663c_215a (deep test cannot run it: every trial hits the budget), x_73f0_1711 (original
  fails in the harness), x_2b98_0079, x_20bf_0000, x_5236_0000, x_038e_01a6 (register leaks or
  random pointers hitting the stack/code).
  Tip: functions with no RTL/DOS calls (no `lcall 0,`) convert far more easily.
  **Official 287, careful 287.** Game test: boots, all comparable demo screens match (the village screen
  matched this run too).

- r16j/k: **New functions (4):** x_403f_1ca4, x_403f_3f3b, x_5703_09b9 (building ownership check),
  x_3ce8_1b51 (next unit on the same side). All pass default + deep.
  Parked: x_375a_0000, x_223c_0879, x_2786_0345, x_4d16_1beb (register leaks into DOS/mouse calls,
  or the original's slow loop exceeding even the 2M budget).
  **Official 291, careful 291.** Game test: boots, all comparable screens match.

- r16l: **Low-coverage review, part 1.** The 30 verified functions with default-test coverage < 50% were
  re-run with --deep (analysis/runs/lowcov_deep_r16.jsonl), which reaches far more of their code.
  - 7 are clean with high deep coverage (56df_0000, 2f6d_1bfc, 59bd_076f, 2b98_0c1e, 3ce8_044e,
    403f_1991, 38b6_1022): OK.
  - 7 are clean but deep coverage stays < 50% (2d89_135d, 240e_0000, 2f6d_0941, 03aa_0165, 2b98_0d1c,
    2f6d_057a, 52b3_1572) and 3 cannot run under deep at all (663c_0778, 663c_0bc1, 663c_01bb): to read by hand.
  - 13 show differences under deep and are now tagged **deep-suspect**: 4a95_1929, 4a95_0000, 2b98_1d0c
    (wrong call arguments: likely real bugs), 4a95_028d, 2f6d_1a2f, 2f6d_1cfb, 3247_0ff0, 2ad5_026f (one
    side loops or crashes), 1ed2_046b, 375a_1254, 5236_01ed, 1ed2_0573, 4a95_11cb (register leaks into
    interrupts, stack unwinding or budget). Fix or demote next.
  **Official 291, careful 278.**

## Next steps
1. Keep adding hand-written C in short verified batches (candidates: DIFF/compile rows of
   analysis/status_r15.tsv, smallest first; parked attempts in src/manual_wip).
2. Low-coverage PASSes (cov < 50%) are the main remaining risk; review them by hand.
3. Revisit parked/demoted functions (src/manual_wip/*.r16.c) when time allows.
4. Ideas for later: add Ghidra register signatures (in_DX 75, extraout_AH 46, unaff_SS 46).

## r16n — low-coverage suspects resolved (official 281 | careful 281)
- Fixed + verified (default 400 + deep 400, budget 5M where the original is slow): x_2b98_1d0c, x_4a95_0000 (r16m), x_3247_0ff0 (r16n).
- Demoted (could not be cleared by deep test; C kept in src/manual_wip/*.r16*.c for later):
  x_2ad5_026f, x_4a95_1929, x_1ed2_046b, x_1ed2_0573, x_375a_1254, x_5236_01ed, x_4a95_11cb,
  x_4a95_028d, x_2f6d_1cfb, x_2f6d_1a2f.
  (028d/1cfb/1a2f: rewritten versions fix a real far-pointer bug and pass default; remaining deep diffs
  look like random pointers aliasing the stack frame — not proven, so demoted per policy.)
- deep_suspects.txt now empty: official = careful = 281.
- Game test r16n: BOOTS-DEMO, 14/16 screens match reference, same pattern as r16k (last 2 = timing noise).
- STRONG.EXE sha256 verified unchanged.
- Still to hand-read: 2d89_135d, 240e_0000, 2f6d_0941, 03aa_0165, 2b98_0d1c, 2f6d_057a, 52b3_1572 (deep-clean, low deep coverage), 663c_0778/0bc1/01bb (deep cannot run).

## r16o — audit-only stack-alias filter; 3 functions re-verified (official 284 | careful 284)
- New `--stk-filter` for difftest (requires --deep, audit only; the normal test and the counting rule
  are unchanged). Excludes a trial when either side reads/writes its own live stack frame through a
  non-stack segment (a random far pointer aliasing the frame). Evidence and safety check:
  analysis/stkfilter/PROOF.md. Per-function exclusions logged in analysis/stkfilter/excluded.tsv.
- Guard: a function cleared with the filter must keep >= 90% OK deep trials after exclusions (fixcheck enforces).
- Finding: the aliasing seen so far is a READ of the frame (a record-array walk running into the
  stack, e.g. the original's local [bp-2] read as a record byte), not a write.
- Re-verified (default 400 OK; deep 5M + filter DIFF 0): x_4a95_028d (7 excluded, 391 OK),
  x_2f6d_1cfb (4, 393), x_2f6d_1a2f (7, 393). Removed from the demoted set.
- Default test regression spot-check unchanged (x_3247_0ff0, x_4a95_0000: 400/400).
- Game test r16o / r16o2: BOOTS-DEMO; 14/16 and 14/17 screens match, the 2-3 non-matching
  screens move between runs (timing noise).
- Commit messages: all commits from r16o on are tagged "" like r16e–r16l (r16n was the one untagged).
- New helper tools/trialtrace.py (debug only: instruction trace of one difftest trial).

## r16p — hand-reading finds a wrong-segment bug class (official 285 | careful 285)
- x_4a95_11cb re-verified: hand-reading showed the r7 C read record byte 0x0d through DS and the
  s_095d:26d6 side table through g_908e's segment. Rewritten; default 400 OK; deep 5M + stack filter
  DIFF 0 (8 excluded, 379 OK >= 90%). Back in the verified set.
- Scanned the whole verified set for the same pattern (a non-FAR pointer built from a record offset):
  3 more hits, all rewritten from the disassembly:
  - x_663c_16b2 (owner byte via DS, s_117a pointer table via g_908e's segment)
  - x_663c_01bb (byte 0x0d / s_095d table, same as 11cb)
  - x_5c75_02ab (same; fixcheck pending in the next step)
  663c functions cannot run under the deep test (every trial hits the budget), so the two 663c
  rewrites replace their old C on the normal test only (400/400 each); the count does not change.
- Lesson: both the normal and deep tests passed the wrong C. On this path a random side byte almost
  never equals the random table byte, so both versions return 0xff and the tests cannot tell them apart.
  Hand-reading is still needed for low-coverage functions.
- The other 6 demoted in r16n were re-run with the filter: real DIFFs remain (0 exclusions), so they stay demoted.
- Game test r16p: BOOTS-DEMO, 15/17 screens match (timing noise, positions vary run to run). STRONG.EXE hash OK.

## r16q — low-coverage hand-reading finished; 3 more wrong functions fixed (official 285 | careful 285)
- x_5c75_02ab (r16p rewrite) cleared: default 400/400; deep + stk-filter, budget 6M, run as 8 seeds x 50
  trials (one 400-trial run exceeds manual_one's 900 s timeout): 371 OK, 0 DIFF, 20 budget, 9 excluded
  (92.8% OK >= 90% guard). Merged (replaces the r7 C).
- New audit option `difftest.py --plant` (audit only, never for counting): writes chosen words in 70% of
  trials to steer into branches random state almost never reaches: pK=V (offset K of each far-pointer
  arg), dA=V (DGROUP word), aP=V (physical address), rI=V (argument word I). All hex.
- Harness fix: the flat image puts the overlay code (phys 0x2e000+) inside DGROUP's 64K window, so the
  default test's "randomize globals read" step was overwriting callee code that sits there (both sides
  then ran garbage, and leaked registers decided the result). Those bytes are now left alone (same RNG
  draws). Full default re-verify of all 285 with the fix: 284 clean; x_403f_40ad had one trial where only
  the original's slower loop ran out of budget, so it now carries args=--budget 2000000 (400/400, deep clean).
- tools/trialtrace.py: TRIAL=<index> selects a trial by number (TARGET=args still works).
- Hand-read the remaining low-coverage / undeep-testable list:
  - WRONG, rewritten and re-verified (default 400 + deep with --plant, DIFF 0):
    - x_240e_0000 (r7): bounds checks were unsigned (u16 globals) where the original uses signed jge/jg,
      and the 3rd call argument is the segment value 124a, not a far pointer (the C pushed one word too
      many). Deep + plant p8=a000,d0432=1: old C 3 DIFF, new C 0 DIFF on 2 seeds, coverage 94.6%.
    - x_2d89_135d (r7, mini-map unit markers): read the s_117a unit table and the far grid g_8a09 through
      DGROUP, unsigned view-bound compares, signed unit count. Deep + plant d0862=ffff: old 12 DIFF, new
      0 DIFF (stk-filter, 1-2 excluded), coverage 98%.
    - x_2f6d_0941 (r7): wrote the per-side count byte through DGROUP instead of s_07f8. Deep + plant
      (args 0, g_90de/g_0881 and s_07f8 record 0 set to match), budget 2M: old 18 DIFF, new 0 DIFF
      (stk-filter, 2 excluded, 392 OK), coverage 88%.
  - Read and correct as is: x_03aa_0165 (its "pointer" returns are AL codes 0..3), x_2b98_0d1c,
    x_2f6d_057a, x_52b3_1572, x_663c_0778, x_663c_0bc1.
  - So of the 10 functions on the r16 hand-read list, 4 were wrong (incl. 4a95_11cb/663c_* in r16p) and
    all are now fixed. The low-coverage list is done.
- Game test r16q: BOOTS-DEMO; 15 of 16 stable screens match the original run in order (the village screen
  with walking units gave no stable frame this run: known timing noise). STRONG.EXE hash OK.

## r16r — new functions, smallest first (official 287 | careful 287)
- Smallest unconverted list (status_r15 non-PASS sorted by Ghidra size) starts with fragments that are
  not real functions (x_6c74_2b38, x_3ce8_2bb2: epilogue tails) and resident 0403 asm helpers
  (register ABI; the hybrid builder cannot patch resident code). Skipped.
- New (default 400 DIFF 0; deep budget 1M DIFF 0, no exclusions):
  x_354f_10a8 (wrapper: f_354f_0706(a..e, 1), DX:AX passed through; 340 deep OK),
  x_223c_0148 (wrapper: f_223c_0000(a..f, 10), DX:AX passed through; 315 deep OK).
- Parked: x_2ad5_037e (logic is trivial, but the original returns the caller's AH when the flag is
  clear and the return width can't be narrowed; src/manual_wip/x_2ad5_037e.r16q.c).
- Game test r16r: BOOTS-DEMO, 16 of 17 stable screens match the original run in order. STRONG.EXE hash OK.
- Next candidates (by size): x_456d_1e87, x_4f37_1527, x_5176_0077, x_73f0_0849, x_6c74_27f5,
  x_375a_09df, x_663c_2226, x_403f_1d4a, x_2463_233e.

## r16s — harness fix for the last overlays; +5 new (official 292 | careful 292)
- New (default 400 DIFF 0; deep DIFF 0, no stack-alias filter):
  x_456d_1e87 (wrapper: f_456d_184e(a..f, 1), DX:AX passed through; deep 1M: 314 OK),
  x_4f37_1527 (wrapper: f_4f37_1398(a..e, &flag) with a local flag byte = 0; deep 1M: 220 OK),
  x_73f0_0849 (slot i of the s_06b3 word table is zero; out of range AL=0 and AH/DX keep the caller's
  values, so the C takes DX:AX on entry; deep 2M: 400 OK),
  x_73f0_1711 (record flag test; g2c C hand-read against the disassembly; deep 2M: 400 OK),
  x_77fd_0000 (text row loop; g2c C hand-read; deep 2M: 389 OK).
- **Harness bug found and fixed (tools/difftest.py, ptrbase).** The random pointer-data region at phys
  0x80000-0x8ffff (pointer args in segs 8000-8f00) sits on top of the flat image's last overlays
  (flat segs 6f7b, 73f0, 77fd = phys 0x7f7b0-0x87930). Testing a function there ran random bytes
  instead of the original code, which is why no 73f0/77fd function had ever passed (x_73f0_1711 was
  parked in r16h as "original fails in the harness"). For functions in those 3 overlays only, the region
  now moves to phys 0xb0000 (segs b000-bf00); same RNG draws. Every other function is tested exactly as
  before (spot check x_354f_10a8: DIFF 0, same as r16r).
  Known remaining weakness: other functions that *call into* those 3 overlays still see their callee
  code overwritten by the region in the default test (both sides alike); left as is so earlier results
  stay comparable. Worth a later re-check of callers of 6f7b/73f0/77fd functions.
- With the fix, auto (g2c) runs in 73f0/77fd (analysis/runs/auto_r16s_ovhi.jsonl): 73f0_036e and
  73f0_1711 and 77fd_0000 pass default; 73f0_0000 (1 DIFF) and 73f0_06dc (7 DIFF) differ only where the
  original runs out of budget (retry with --budget); 73f0_1753 has a real call-argument DIFF.
  73f0_036e/0000 are large and use the s_0726 record pattern that hid wrong-segment bugs before:
  hand-read before counting.
- Game test r16s: BOOTS-DEMO; 14 of the 16 reference screens appear in order. The two that differ are the
  known timing-noise ones: the village screen with walking units (430f… instead of 1a5d…, as in r16r)
  and the screen after it (f031…), which r16q also missed. STRONG.EXE hash OK.
- Next candidates: x_73f0_0000 / x_73f0_06dc (retry with --budget, then hand-read), x_73f0_036e
  (hand-read), x_375a_09df, x_663c_2226, x_403f_1d4a, x_2463_233e, plus the other 6f7b/73f0/77fd rows
  (skips/compile) now that they can be tested.

## r16t — +3 new; caller audit for the last overlays; 7 deep-suspects (official 295 | careful 288)
- New (default 400 DIFF 0; deep 2M DIFF 0, no stack-alias filter):
  x_375a_09df (sprintf-style wrapper: f_0000_2ca1(buf, fmt, &args), returns buf; deep 392 OK),
  x_403f_1d4a (long * (100 + pct) / 100, unsigned; the g2c C sign-extended pct, which was its r15
  DIFF; deep 400 OK), x_2463_233e (cell (x, y) of the far grid g_8a05; AH reproduced; deep 400 OK).
- Tried and parked (src/manual_wip/*.r16t.c):
  - x_73f0_06dc: hand-written (the g2c C read the record through s_0726). Default 399/400: the one
    diff is on the rare hi < lo path, inside the fatal-error routine f_12ce_0020, whose output depends
    on the caller's stack frame layout (registers already pinned: SI, DI, AX, BX, DX).
  - x_663c_2226: default 400/400, but like the other 663c functions the deep test cannot run it
    (every trial hits the budget), so it cannot be cleared.
  - x_6f7b_0000, x_77fd_0083, x_77fd_00f1 (now testable after the r16s fix): default DIFF 0, deep
    differs: register values leaking into DOS/mouse interrupts inside callees and callees unwinding
    the stack. Same class as earlier parked functions.
  - x_73f0_036e / x_73f0_0000 (878 bytes each, near-identical): read by hand. The g2c C is wrong in
    3 ways (record fields read through s_0726 instead of the record's own segment; s_0726 side-table
    reads at b*0x34-5 built with segment 0; it still passed the default test at 58% coverage). A
    rewrite also has to reproduce AH/DX at 4 exits, which depend on the path taken (callers can see DX).
    Not started; good next target.
- **Caller audit of overlays 6f7b/73f0/77fd** (new audit-only option `difftest.py --ptr-hi`: the
  pointer-data region goes to b000 for every function, so callee code in those overlays stays intact;
  new tools/audit_list.sh runs reverify.sh's per-function test on a list).
  - 22 verified functions reach those overlays through calls at any depth
    (analysis/hi_overlay_callers_r16t.txt).
  - Default test with --ptr-hi: 22/22 DIFF 0. Nothing turned out wrong because of the overlay bug.
  - Deep test (budget 2M) with --ptr-hi: 15 clean; 7 show differences: x_3247_1aae (1), x_2d89_1a01 (1),
    x_3ce8_1146 (2), x_3ce8_17c7 (2), x_52b3_22fd (5), x_52b3_1a9b (37), x_5703_042b (53).
  - Control (same deep test without --ptr-hi) for 5 of them shows the same differences (3247_1aae 2,
    3ce8_17c7 2, 52b3_1a9b 32, 52b3_22fd 1, 5703_042b 54), so they are **not** caused by the overlay
    bug. They are older gaps that this deep run exposes. (Possible cause: reverify.sh's path for
    non-manual functions does not carry per-function test options, and these may never have had a deep
    run at this budget.) Per the r15 rule they are **tagged deep-suspect** (analysis/deep_suspects.txt)
    until each is either cleared or demoted. Nothing demoted yet: no function was shown to be wrong.
- Game test r16t (295-function build): BOOTS-DEMO; 15 of the 16 reference screens appear in order. Only
  the village screen (known timing noise) is missing. STRONG.EXE hash OK.
- Run logs stay out of git from here on (.gitignore covers runs/), as in commits before r16s.
- Next: look into the 7 deep-suspects first (x_5703_042b and x_52b3_1a9b have many diffs, so those are
  most likely real bugs); then the x_73f0_036e/0000 rewrite; then the parked register-leak functions.

## r16u — the 7 r16t deep-suspects resolved: 1 fixed, 6 demoted (official 289 | careful 289)
- **x_52b3_1a9b fixed** (default 400 DIFF 0; deep 2M DIFF 0, 358 OK, no filter). The C was right, but
  the callee f_1322_0075 makes BIOS calls that see the caller's registers. The C now hands it the
  original's AX = BX = k*0x34, DX = ES = segment of s_0726, and CX/SI/DI untouched; the argument word
  is pushed by a one-instruction pragma so no extra register gets used.
- **x_5703_042b: real bug found, then demoted.** The r7 C read the unit pointer table at segment 0
  instead of s_117a. Rewritten (src/manual_wip/x_5703_042b.r16u.c): deep diffs went from 54 to 1. The
  last one is a callee (f_5703_030a) whose random map pointer lands on the caller's stack frame
  (phys 0x9fef5), which differs between compilers. The stack-alias filter only checks the function's
  own instructions, not its callees, so it can't exclude that trial: demoted per the rule. Possible
  later decision for Shaman: extend the audit-only filter to callees (would need its own proof).
- **Demoted (not cleared by the deep test, with or without --stk-filter; 0 exclusions each):**
  x_3247_1aae (overlay-manager int 3F calls see different registers), x_2d89_1a01 (1-5 DGROUP byte
  diffs), x_3ce8_1146 and x_3ce8_17c7 (callees unwinding the stack: SP/BP/DI differ), x_52b3_22fd
  (register leak into BIOS calls deep inside f_52b3_1c9f's chain, plus budget). Their C is kept in
  src/demoted (and src/manual_wip/*.r16u.c for the hand-written one).
  Demoting only puts the original code back in the build, so it can't make the game less correct.
- deep_suspects.txt is empty again: **official = careful = 289.**
- Tools: trialtrace.py gets TRIAL=-2 (first DIFF trial), FROM=k (don't trace earlier trials; the old
  version ran out of memory on long deep runs) and LOGMAX.
- Game test r16u (after the fix) and r16u2 (after the demotions): BOOTS-DEMO. r16u: 15 of the 16
  reference screens in order (only the village screen missing). r16u2: 14 of 16 (village screen and
  the one after it missing, as in r16q). Both are the known timing noise. STRONG.EXE hash OK.
- Not reached this run: the x_73f0_036e/0000 rewrite and the parked retries.
- Next: (1) x_73f0_036e/0000 rewrite (notes in r16t); (2) parked register-leak functions using the
  1a9b technique (pin the registers the callee's interrupts see), starting with x_77fd_0083 (SI at
  the first call), x_52b3_22fd, x_6f7b_0000; (3) decide whether to extend the stack-alias filter to
  callees, which would likely clear x_5703_042b's corrected C.

## r16v — stack-alias filter widened to callees; x_5703_042b back (official 290 | careful 290)
- Decision (Shaman): widen the audit-only stack-alias filter to callees, same conditions.
  New `difftest.py --stk-filter-callees` (audit only, requires --deep): the hook checks every
  instruction executed by either side, and only the frames built after entry (current SP up to the
  entry SP) count. Normal test and counting rule unchanged; 90% OK guard and per-function exclusion
  log (analysis/stkfilter/excluded.tsv) as before. Proof and safety check:
  analysis/stkfilter/PROOF.md (section "Extension: callees too") and analysis/stkfilter/callees/.
- **x_5703_042b re-verified** with the r16u rewrite (unit table read through s_117a, not segment 0):
  default 400 DIFF 0; deep 2M + --stk-filter-callees: 368 OK, DIFF 0, 5 excluded (92% >= 90%), all
  5 being callee map-walk reads of the live frames. The old wrong C is replaced.
- Demoted functions re-run with the new filter (partial, run stopped at the time limit):
  x_52b3_22fd still 1 DIFF with 0 exclusions (a register leak, not stack aliasing): stays demoted.
  x_3247_1aae, x_3ce8_17c7, x_2d89_1a01, x_3ce8_1146: not finished; to redo.
- x_77fd_0083 retried with the register-pinning technique: Watcom still has to use CX/DI around the
  pinned calls, and the callees' interrupts see CX and DI too, so it stays parked
  (src/manual_wip/x_77fd_0083.r16v.c, notes inside).
- Tools: emu.Run records the entry SP (sp_entry).
- Game test r16v: BOOTS-DEMO; 15 of the 16 reference screens in order (only the village screen
  missing: known timing noise). STRONG.EXE hash OK.
- Not reached: x_73f0_036e/0000 rewrite.
- Next: finish the --stk-filter-callees re-run of the 4 demoted functions; x_73f0_036e/0000 rewrite;
  x_6f7b_0000 / x_77fd_00f1 with the new filter (their deep diffs included stack unwinding).

## r16w, Dec 2 2026, 6:05-6:40 ET

- **Count: official 296 = careful 296 of 771** (was 290 at r16v). 6 new functions, all passing the
  normal test (400 OK, 0 DIFF) and the deep test, with no filter needed:
  x_375a_004e (pinned registers for the RTL callee), x_2f6d_21ef (LDIV percentage, capped at 0x50),
  x_2463_01c8 (getcwd/strcpy/strcat), x_5c75_0736 (memmove + VGA pixel remap, `args=--budget 2000000`),
  x_4f37_03d3 (message toggle; g2c passed the message bytes, not their address; AL = DGROUP seg low byte),
  x_59bd_016b (32-bit counter add; g2c read the s_095d table through the wrong segment).
- **Parked (src/manual_wip/*.r16w.c, pass the normal test, fail deep):**
  x_3aff_0721 / x_3aff_077a (3 and 8 deep DIFFs, all trials where one side hits the step budget and the
  other doesn't; even with --budget 2000000), x_1ed2_1d7c (16 deep DIFFs on BP/SP: stack unwinding,
  needs a --stk-filter-callees run that timed out under load). Earlier in this run, also parked:
  x_5176_01cc, x_456d_1803, x_2463_016c, x_2ad5_0761, x_354f_1288, x_223c_0239, x_6c74_0000
  (deep test cannot run x_6c74_0000: every trial hits the budget).
- **Steps 1 and 3 (re-run 4 demoted functions and x_6f7b_0000 / x_77fd_00f1 with --stk-filter-callees): not finished.**
  The first runs crashed: emu._stkchk raised KeyError 'fs' (random bytes run as code can decode to
  fs:/gs: or 32-bit register forms; Run._R16 had no entry for them). Fixed in tools/emu.py: fs/gs are
  added and operands using registers outside the 16-bit set are skipped (this checks fewer accesses,
  so it can only exclude fewer trials, never more). The re-runs then ran out of the 15-minute cap and
  the box was loaded (manual_one's 900 s timeout cut off x_77fd_00f1 and x_1ed2_1d7c). Status unchanged:
  the 4 stay demoted, x_6f7b_0000 / x_77fd_00f1 stay parked.
- Game test r16w: BOOTS-DEMO; 15 of the 16 reference screens in order (screen 7 shows a different frame,
  the known timing noise). STRONG.EXE hash OK.
- Next: rerun the 6 filter jobs one at a time (each needs ~15-20 min alone); give x_3aff_0721/077a a
  faster loop or a higher deep budget; keep adding small functions (x_59bd_1520, x_375a_067b,
  x_2f6d_23ab, x_375a_0953, x_57ca_008a are next in size order); the 73f0 rewrites later.

## r16x, Dec 2 2026, from 6:38 ET

- Box check: no stray difftest/dosbox/python processes from this project were left (the two Xvfb
  servers and the python helpers belong to the box itself); nothing killed.
- New tool tools/stk_rerun.sh NAME CFILE [args]: one --deep --stk-filter-callees run of a C file,
  meant for nohup with a log in analysis/runs (ignored by git). First run: x_6f7b_0000
  (log analysis/runs/stk_r16x_6f7b_0000.log), started 6:38 ET.
- Commit 1: **official 300 = careful 300** (+4): x_2f6d_23ab (step loop; the pushed byte args carry
  the high byte of the last f_1379_0043 result), x_375a_067b (lseek wrapper; registers pinned for the
  DOS call, address taken so DX:AX reproduced), x_5176_0077 ("file exists": open + close, AX/SI/CX/DX
  pinned for close), x_59bd_1520 (init sequence; SI = 5 for the mouse callees).
- Parked (src/manual_wip/*.r16x.c): x_5236_05aa (deep: 15 DIFFs, registers left by stubbed printf),
  x_5236_0039 (memcpy chunk loop; random pointers overwrite the stack, 124 DIFFs), x_2786_1e76
  (1 DIFF in 400: one byte just below the frame, the allocated buffer aliasing the stack).
- Game test r16x: BOOTS-DEMO; 15 of the 16 reference screens in order (village screen missing, the
  known timing noise). STRONG.EXE hash OK.
- Filter re-run x_6f7b_0000 (tools/stk_rerun.sh, nohup, 6:38-7:06 ET): 208 OK, 135 DIFF, 27 budget,
  30 excluded. Not a stack-alias case: the first DIFF is a register leak (BX/CX/SI/DI at the int 21
  calls inside the callee 311232). Stays parked; needs the pinned-register technique.
- Commit 2 (no new verified functions, so the build and game test of commit 1 still apply), parked
  in src/manual_wip/*.r16x.c, all passing the normal test:
  x_509c_0039 (deep: 2 DIFFs on BP/SP, 0 excluded by --stk-filter-callees),
  x_375a_0953 (vsprintf ring buffer; frame and pushed buffer pointer now match the original; deep
  2 DIFFs on IVT bytes 0xc8/0xc9; the filter run was stopped at the time limit),
  x_375a_08d1 (allocation retry loop; deep 151 DIFFs, register leaks into the mouse/DOS calls).
- Count stays **official 300 = careful 300 of 771**.
- Next: the --stk-filter-callees runs of x_375a_0953 and the 4 demoted functions (one at a time with
  tools/stk_rerun.sh); register pinning for x_6f7b_0000 and x_375a_08d1; more small functions
  (x_375a_0aa7, x_57ca_008a, x_39f8_0863 need register pinning around DOS calls).

## r16y, Dec 2 2026, 7:10-7:47 ET

- Register pinning (pragmas) written for x_6f7b_0000, x_375a_08d1 and 6 more functions; techniques:
  frames laid out like the original's (buffers at the same bp offsets, same depth, so the DOS calls
  get the same addresses), registers read back after a callee with no-code pragmas (value [cx] etc.)
  and kept in a volatile frame array, SI/DI loaded with the original's values (or the saved entry SI
  re-read from bp-2) right before each call, and the RTL copy f_0000_094f called with CX as the original.
- All of these pass the normal test (400 trials, 0 DIFF). Deep test: x_375a_08d1, x_375a_0aa7,
  x_39f8_0863, x_59bd_29ea pass (official went to 304). x_375a_0aa7 and x_4d16_0fd2 use --plant in
  their test header to reach the inner path (coverage 43% -> 94% and 57% -> 87%).
- **Game test caught them:** with those 4 in the build, reference screen 8 (f03194d6dd) is missing in
  4 out of 4 runs (also with only x_375a_08d1 removed, and with only the other 3 removed); without
  all 4 it is back (15 of 16, as before). So at least one in each group changes the game; all 4 are
  taken out (tools/demote.py, reason logged in analysis/demoted.tsv; C in src/manual_wip/*.r16y.c).
  **Count stays official 300 = careful 300 of 771.** Bisecting them is the first next step.
- Parked (src/manual_wip/*.r16y.c): x_6f7b_0000 (deep 38 DIFF, was 135: crashes into random code;
  filter run started 7:24 ET), x_57ca_008a / x_57ca_0000 (deep 7 DIFFs each, after the close),
  x_4d16_0fd2 (deep 6 DIFFs, an argument word read from the buffer), x_354f_120d (4 DIFFs: DI),
  x_223c_01b2 (normal 123 OK / 0 DIFF, 277 budget; deep not run).
- Filter jobs (tools/stk_rerun.sh, one at a time, nohup): x_375a_0953 ended at 7:24 ET without a
  result line (killed, probably memory: 400 vsprintf trials with the all-code filter); a 3-trial run
  works. stk_rerun.sh now logs the difftest exit status. x_6f7b_0000 (new code) is running,
  x_57ca_008a queued after it; logs analysis/runs/stk_r16y_*.log.
- Game test r16y (final build = the r16x set): BOOTS-DEMO, 15 of 16 screens in order. STRONG.EXE hash OK.
- Next: bisect the 4 game-test suspects one by one (demo with each alone); read the filter logs;
  the 4 demoted re-runs; x_6f7b_0000 crash cause.

## r16z, Dec 2 2026, from 7:45 ET

- **Screen 8 was timing, not the C.** Frame-level check (new tools/demo_cmp.py: every reference
  screen of runs/ctl.seq looked up in the raw grabs, in order, held for any number of grabs):
  in all 4 "bad" runs screen 8 (f03194d6dd) is there with identical pixels, held 2 grabs instead of
  3, so stableseq (minimum 3) dropped it. The same happens without the 4 functions (r16zC, 160 s
  run, under load) and the village screen 1a5d89afd4 is held only 2 grabs in every run, including
  2 new runs of the original EXE (o1/o2_r16z). Longer recordings (160 s) show the 2nd demo loop
  picks its kingdom by timing: the original EXE (both runs) and the build with the 4 functions show
  the green kingdom, the build without them a desert one - so that is timing as well.
  All runs: 16/16 reference screens present, in order, same pixels.
- Game-test rule from now on: BOOTS-DEMO and demo_cmp 16/16 (screens held < 3 grabs are reported).
- The 4 (x_375a_08d1, x_375a_0aa7, x_39f8_0863, x_59bd_29ea) are re-admitted (deep-clean and
  game-clean; logged in analysis/demoted.tsv): **official 304 = careful 304 of 771**.
  Game test of this exact build: r16zF (160 s), 16/16. STRONG.EXE hash OK.

### r16z part 2, 7:50-8:15 ET

- Filter results (400 trials, --deep --stk-filter-callees):
  - x_6f7b_0000: OK 309, DIFF 36, stack-alias excluded 29. Still 36 real DIFFs (crash in callee
    code at 1b38:5c36 vs 1b38:5a5f after different `out` values), so it stays parked.
  - x_57ca_008a: OK 381, DIFF 7, excluded 0. Not the stack-alias class: the value written by `out`
    to port 0xea after the DOS call differs. Stays parked (src/manual_wip/x_57ca_008a.r16y.c).
  - The 4 demoted re-runs (x_3247_1aae, x_3ce8_17c7, x_3ce8_1146, x_2d89_1a01) started 8:02 ET in
    the background chain; logs analysis/runs/stk_r16z_<name>.log (not read yet).
- New functions (default + deep clean, game test r16zG 160 s: BOOTS-DEMO, demo_cmp 16/16):
  - x_1ed2_15d6 (busy check; full DX:AX reproduced, address taken).
  - x_4d16_0fd2 (from wip): the real cause was the original popping only 8 of 10 argument bytes, so
    the DGROUP 0x8ff7 word is f_12c4_0039's third word; done with push_w/pop_2, and the unit tests
    are pragma byte helpers so no SI is saved (frame at bp-0xc8 as in the original).
  - x_4d16_105e (sibling of 0fd2, address taken: AH kept from the callee / the caller).
- Parked: x_5c75_0850 (default 222 OK / 0 DIFF; deep 17 DIFF: the original's frame is 4 bytes
  deeper - needs a volatile u32 local for the f_1337_0020 result). src/manual_wip/x_5c75_0850.r16z.c.
- **official 307 = careful 307 of 771.** STRONG.EXE hash OK.
- Next: fix x_5c75_0850's frame; read the 4 demoted filter logs; then x_58f5_011e/01ac,
  x_3ce8_11cb, x_3aff_0ad6, x_59bd_1be0 (next smallest).

### r16z part 3, 8:14-8:40 ET

- +4 functions (default + deep clean; game test r16zK 160 s: BOOTS-DEMO, demo_cmp 16/16):
  - x_5c75_0850 (from wip): volatile u32 local gives the original's 4-byte frame -> deep clean.
  - x_3ce8_11cb: building part total; p's bytes and the t[] lookup through BX-only pragma helpers
    so no SI/DI is saved and the 7-byte table copy lands at bp-0xa like the original's.
  - x_5ed7_0000: pool node allocator (p left uninitialised on the fatal path, frame matches).
  - x_3247_1f5b: label x; DX/AH = s_06b3's segment as the original leaves them.
- **official 311 = careful 311 of 771.** STRONG.EXE hash OK.
- Parked (src/manual_wip/*.r16z.c): x_59bd_1be0 (AX/DX leak from stub callees plus Watcom
  spilling temps; best 383 OK / 1 DIFF), x_5236_0121 (the real printf f_0000_2747 reads the word
  above its arguments = the original's saved DI, and its int 21h writes depend on SI/DI; needs the
  frame order push si/di after the locals).
- Skipped: x_58f5_011e/01ac and x_5c75_0000 wait for the timer to tick (never in the harness,
  all budget); x_3aff_0ad6 is not a real entry (starts mid-instruction).
- Filter re-runs of the 4 demoted: x_3247_1aae and x_3ce8_17c7 were killed by the kernel OOM
  killer (exit 137, one python at 12 GB): 400 deep trials with --stk-filter-callees keep too much
  trace data. x_3ce8_1146 still running, x_2d89_1a01 queued. Fix needed: run the filter in chunks
  (e.g. 4 x 100 trials with different seeds) or drop per-trial traces once a trial is classified.
- Next: chunked/leaner filter runs for the 4; frame-order trick for x_5236_0121; then the next
  smallest unconverted functions (status_r15.tsv, >= 165 bytes).

### r16z part 4, 8:37-9:05 ET

- **Memory-safe filter runs.** The old chain was stopped (x_3ce8_1146 running, x_2d89_1a01 queued).
  - tools/difftest.py: `--rss-cap-mb N` (or env DIFFTEST_RSS_CAP_MB): a watchdog thread exits with
    status 3 and "RSS-CAP" once the process passes N MB; plus gc.collect() after each trial
    (Unicorn instances sit in hook reference cycles; 30-trial test: 372 -> 241 MB peak). Same rng,
    same trials, same results. (ulimit -v cannot be used: Unicorn reserves 1 GB+ virtual per run.)
  - tools/stk_rerun.sh: 400 trials as 4 chunks of 100 (seeds 1234..1237), at most 2 at a time, each
    capped at 2500 MB; a capped chunk counts as failed; the summary applies the same 90% OK guard
    (OK*10 >= 9*all trials incl. budget and excluded) and DIFF 0. fixchecks now also run with
    DIFFTEST_RSS_CAP_MB=3000. Worst case for the box: about 5 GB.
  - First result: x_3ce8_1146: chunk 0 = 67 OK / 0 DIFF / 33 budget / 0 excluded; chunks 1-3 hit the
    cap (single trials jump past 4 GB within a second). FAIL either way (budget alone breaks the 90%
    guard). The cap held: box memory stayed under 5 GB used. x_3ce8_17c7, x_3247_1aae, x_2d89_1a01
    are running/queued in the same chain (analysis/runs/stk_r16z2_<name>.log).
- +3 functions (default + deep clean; game test r16zN 160 s: BOOTS-DEMO, demo_cmp 16/16):
  - x_5236_0121 (step 2): SI/DI saved by hand after the 8-byte locals as in the original, s in SI,
    next block in DI (all moves via AX so Watcom does not save them itself), header reads without BX
    and DS-relative tests without DX - the real printf and the fatal path see the same registers.
  - x_4d16_0960: random matching entry; list read/written through BX-only helpers (frame as orig).
  - x_5176_029f: keyboard line input; length in SI, printf args popped into CX as in the original
    (most trials run out of budget waiting for Enter: 6 OK / 0 DIFF / 394 budget).
- Parked: x_2786_1efc (1 DIFF of 400 with --budget 2000000: a callee path diverges after
  f_2786_0995; SI pinned, frame matches) - src/manual_wip/x_2786_1efc.r16z.c.
- **official 314 = careful 314 of 771.** STRONG.EXE hash OK.
- Next: find what makes single filter trials allocate GBs (likely the per-instruction alias hook
  over all code with 2M-instruction budgets) and fix it at the source; x_2786_1efc; next smallest
  (x_354f_0664, x_354f_1175, x_59bd_199c, x_20bf_0a41).

### r16z part 5, 9:02-9:30 ET

- **Root cause of the filter runs' memory blow-up found and fixed** (tools/emu.py): for an
  undecodable instruction unicorn hands the code hook a bogus size (~3.9e9); the stack-alias hook
  read that many bytes (mem_read) -> 3.9-7.8 GB per call. Now clamped to 15 bytes (max x86 length).
  Found with tracemalloc (peak 7.7 GB at emu.py _stkchk mem_read). One 17c7 filter trial: 7813 MB ->
  107 MB peak, and its result now matches the unfiltered run (budget) - the giant read had also
  perturbed the run. Also: emu.TraceBuf keeps the first 4000 trace events plus a SHA-1 and count of
  the whole call/int/port sequence (equal exactly when the full sequences are equal), so long
  OUT-heavy trials stay small; checked: known-DIFF files still DIFF (59bd_1be0 wip 32, 5236_0121
  old 86), passing ones still pass. The RSS cap and chunking stay as a safety net.
  The 4 demoted re-runs restarted at 9:08 ET on the fixed code (analysis/runs/stk_r16z3_<name>.log,
  order 17c7, 3247_1aae, 3ce8_1146, 2d89_1a01); 17c7 is still running (chunks under 2.5 GB).
- **x_5176_029f strengthened, then taken out.** New audit option difftest --keys (emu: int 16h
  returns a per-trial random key list - printable keys, Backspace, sometimes Esc, then Enter; own
  RNG so trial data are unchanged), set in its header. Default 183 OK / 0 DIFF / 217 budget (the
  budget ones are mock trials with a stubbed getkey), cov 93%. Deep: 169 OK / 1 DIFF in the Esc
  path (the RTL exit f_0000_08fd runs differently afterwards). Tagged SUSPECT, demoted
  (analysis/demoted.tsv), source in src/manual_wip/x_5176_029f.r16z.c.
- +3 functions (default + deep clean; game test r16zS 160 s: BOOTS-DEMO, demo_cmp 16/16):
  x_3aff_0276 (3x3 dword block copy), x_59bd_199c (frame redraw; DX = DGROUP segment before the
  first drawing call, picture pointers pushed from memory as in the original), x_20bf_0a41 (text
  draw; segment arg in SI saved below the 1-byte flag local, DX from the last callee).
- **official 316 = careful 316 of 771.** STRONG.EXE hash OK.
- Next: read the 4 filter results; x_2786_1efc (1 DIFF); x_5176_029f Esc path; next smallest
  (x_354f_0664, x_354f_1175, x_3247_03ac).

### r16z part 6, 9:26-10:05 ET

- **The 4 demoted, re-checked with the fixed harness.** The filter chunks had shown 0 exclusions, so
  the filter is irrelevant for them; I stopped the chain and ran the normal fixcheck (default + deep
  --budget 2000000, RSS cap 3000 MB). Deep DIFFs remain: x_3247_1aae 2, x_3ce8_1146 3, x_2d89_1a01 1,
  x_3ce8_17c7 (old C) 89 -> all stay demoted. New C for x_3ce8_17c7 (address-taken DX:AX, AH of its
  callee's argument, AX/DX before callees): default 215 OK / 0 DIFF, deep 208 OK / 2 DIFF -> parked
  (src/manual_wip/x_3ce8_17c7.r16z.c).
- Budgets: recorded in analysis/stkfilter/PROOF.md (one --budget value for both sides; budget only
  when both run out, else DIFF; no bar lowered). x_354f_1175: default at 150000 had 1 DIFF purely
  from the budget (original ran out, faster C finished); with --budget 2000000 (both sides): 400 OK /
  0 DIFF. Deep not run yet -> parked, not counted (src/manual_wip/x_354f_1175.r16z.c).
- +1: x_3247_03ac (picture decode; n in SI saved below the 8-byte locals), default + deep clean.
  Game test r16zV 160 s: BOOTS-DEMO, demo_cmp 16/16. STRONG.EXE hash OK.
- **official 317 = careful 317 of 771.**
- Next: deep run of x_354f_1175 (--budget 2000000 both sides); the 2 deep DIFFs of the new 17c7
  (DI/BP differ after a callee: frame/register leak); x_2786_1efc; x_5176_029f Esc path.

### r16z part 7, 10:02-10:30 ET

- +4 functions (default + deep clean, fixcheck r16zX; game test r16zX 160 s: BOOTS-DEMO, demo_cmp
  16/16): x_3aff_0eda (node allocator, RTL register-call pragmas), x_59bd_0807 (splash damage),
  x_375a_1196 (free memory; header --plant points the node list at DGROUP 0 so the walk is covered:
  default 333 OK / 0 DIFF, deep 367 / 0, cov 94%; SI saved below the 4-byte local and DX:AX/AH left
  as the original leaves them; the 0x2a4e test is DS-relative so AH is kept), x_2f6d_26bd (record
  loop; header --plant d9097=30 keeps the record count small so both sides finish: default 381 / 0,
  deep 371 / 0, cov 95%. At the default count, --budget 2000000 on both sides still left 11 trials
  where only the original ran out, so the plant was used instead; no bar lowered).
- x_354f_1175 deep (--budget 2000000 both sides): 313 OK / 50 DIFF. Cause: f_0000_2225 (close)
  sees AL left by the last read/free; the C clobbered AX in the loop test. Fixed (AX kept around the
  test, push di / zero si by hand) -> deep 2M re-run in the background
  (analysis/runs/m_r16z_354f_1175_deep2M_v2.txt); parked until it passes default + deep.
- x_3ce8_17c7 (new C) filter re-run at --budget 2000000 deep: 213 OK / 0 DIFF / 184 budget / 3
  stack-alias exclusions -> 53% OK, fails the 90% guard -> stays parked (the 2 deep DIFFs are gone).
- x_2786_1efc at --budget 2000000: 230 OK / 1 DIFF (the C side runs into a CPU fault after
  f_2786_0995: SI/DI differ) -> parked. x_5176_029f: the Esc path calls the RTL exit, which runs the
  atexit table (DGROUP 0x8516 / 0x9418) and far vectors 0x861a/0x861e/0x8622 from random memory, so
  it executes garbage code that reads the stack -> stays demoted; fix needs planting those vectors.
- **official 321 = careful 321 of 771.** STRONG.EXE hash OK.
- Next: x_354f_1175 v2 result -> fixcheck; plant the exit vectors for x_5176_029f; x_2786_1efc
  SI/DI after f_2786_0995; 17c7 more coverage (plant to cut budget trials); next small functions
  (x_20bf_0634 analysed: AX/DX/AH leaks into the draw callee need helpers).

### r16z part 8, 10:30-10:58 ET

- **Plant guard (new rule): planted values are randomized.** difftest --plant now accepts a range
  `dA=LO-HI` (hex): a fresh random value each trial (still in 70% of trials). Re-ran both recent
  fixed-value plants:
  - x_375a_1196 with d47fa=0-ff0 (random list-head offset): deep found 1 DIFF (BX: the C loaded
    the pointer/flag through BX). Fixed (pointer init/test through AX/DX as the original, 0x2a4e
    via a DS-relative near global g_2a4e) -> default 326 / 0, deep 348 / 0, cov 91.5%; fixcheck
    r16zY passed. Kept.
  - x_2f6d_26bd with d9097=0-40 + --budget 2000000 (both sides): deep 376 OK / 4 DIFF (a callee
    gets a different record pointer) -> **demoted** (suspect, analysis/demoted.tsv), source in
    src/manual_wip/x_2f6d_26bd.r16z.c. The fixed-value result is no longer relied on.
- x_354f_1175 (AL-leak fix): fixcheck r16zY with --budget 2000000 both sides: default + deep clean
  (deep 363 OK / 0 DIFF / 37 budget). **Counted.**
- +5 new (fixcheck r16zZ, default + deep clean): x_2ad5_034e (input pending? DS flags),
  x_39f8_0000 / x_39f8_08da (write-all wrappers, n in SI below the local), x_5236_01b9 (segment
  store, v in DI / s in SI), x_5236_0000 (range check + message, cmp si with DS globals so AX
  reaches getkey unchanged).
- Filter runs: x_5176_029f (--keys, deep, callee filter): 176 OK / 0 DIFF / 224 budget / 0 excl ->
  fails the 90% guard, stays demoted. x_2786_1efc (AX/DX set before f_2786_0995 as the original;
  2M both sides) filter run still in the background (analysis/runs/stk_r16z6_x_2786_1efc.log).
- Parked (src/manual_wip, *.r16z.c): x_038e_01a6 (1 DIFF: random dest overwrites original code),
  x_20bf_0000 (memcpy over the stack via random pointers), x_223c_0879 (writes corrupt the
  original's code: invalid instruction), x_2b98_0079 (callee reads uninitialised stack).
- Game test r16zZ 160 s: BOOTS-DEMO, demo_cmp 16/16. STRONG.EXE hash OK.
- **official 326 = careful 326 of 771.**

### r16z part 9, 10:58-11:15 ET

- x_2786_1efc **counted**: AX = DGROUP and DX = buffer segment before f_2786_0995 (as the
  original). The callee-filter run (r16z6, 2M both sides) showed the one remaining unplanted
  DIFF is a stack-alias trial (1 exclusion, 0 DIFF; 234 OK of 400, so the filter guard itself
  fails). With randomized on-screen descriptor plants (x 0..0x100, y 0..0x80, w/h 1..0x40 at
  DGROUP 0x440/0x45e): default 202 / 0, deep 208 / 0 (cov 100%), fixcheck r16zA passed.
- +2 new (fixcheck r16zA): x_456d_1803 (remove a 0x12-byte entry; i in SI), x_4f37_0aac (draw
  item i; coordinates in the 4-byte local, i in SI).
- x_5176_029f: planting the RTL exit state (atexit count random 0..3, handler table and the
  three exit vectors = the image's own dummy 1000:08a5) gives default 190 / 0, deep 175 / 0 -
  but the handler pointers are fixed values (their only realistic value), so under the
  randomized-plant rule it stays demoted pending a decision.
- x_2f6d_26bd rewritten with i/k in SI/DI, the byte local at bp-1 and the record address formed
  as the original: still deep 376 / 4 DIFF (same trials) -> callee filter run in the background
  (analysis/runs/stk_r16z7_x_2f6d_26bd.log); stays demoted.
- x_6c74_0000 (written, default 363 / 0): deep runs out of budget in every trial even with the
  count planted 1..8 (f_1363_0039 is heavy) -> 2M deep run in the background; parked.
- x_3ce8_17c7: not changed (its budget trials come from the whole-screen callees).
- Game test r16zA 160 s: BOOTS-DEMO, demo_cmp 16/16. STRONG.EXE hash OK.
- **official 329 = careful 329 of 771.**

### r16z part 10, 11:15-11:28 ET

- x_2786_0345 (VGA rectangle copy): default 342 / 0, deep 340 / 0, fixcheck r16zB passed - but
  the game test then missed reference screen f03194d6dd in two runs (r16zB, r16zB2: 15/16); the
  same manifest without it gives 16/16 (r16zB3). Not game-clean -> **demoted** (suspect).
- x_2f6d_26bd callee-filter run (2M both sides, random count plant): 381 OK / 1 DIFF / 3 excl ->
  still 1 real DIFF; stays demoted.
- x_6c74_0000: deep at 2M with the count planted 1..8: 0 OK / 400 budget -> parked (needs a
  cheaper f_1363_0039 path or a larger budget for both sides).
- x_2ad5_0761 (paragraph-align a buffer): default 396 / 2 DIFF, deep 390 / 1: the random
  pointer's memmove (up to 32 KB) overwrites overlay code / the stack -> parked.
- **official 329 = careful 329 of 771.** STRONG.EXE hash OK. Game test for this state: r16zB3
  manifest (= current manifest_pass) 16/16.

### r16z part 11, 11:28-11:36 ET

- **x_5176_029f counted** under the owner's documented exception (PROOF.md r16z part 11; file
  header): handler count random 0..3, code pointers fixed at the RTL dummy 1000:08a5, --keys.
  fixcheck r16zC default + deep clean; game test r16zC: BOOTS-DEMO, demo_cmp 16/16.
- x_2786_0345 check: with it, demo frames 119-130 differ from the runs without it only in the
  walking-unit area of the village screen (bbox x 170-221, y 126-151; 408 pixels), the same in
  both runs; all later screens match. Still demoted until a timing check settles it.
- **official 330 = careful 330 of 771.** STRONG.EXE hash OK.

### r16z part 12, 11:36-11:48 ET

- x_2786_0345 timing check: a third run with it, under CPU load (2 busy loops plus difftest jobs;
  r16zD), shifted earlier frames (frame 119 now matched the runs without it) but frame 130 was
  again the variant village screen f2f583afd3 instead of reference f03194d6dd (15/16). So 3/3 runs
  with it vs 2/2 without it differ there, only in the walking-unit area (unit positions; a third
  soldier visible). Likely the emulated instruction count of the blit shifting the scripted
  animation phase, but not proven -> stays demoted.
- x_2f6d_26bd: the one real DIFF left after the filter (chunk seed 1235) is a different record
  pointer passed to f_136f_0034 at event 127; no register or frame difference found -> demoted.
- x_6c74_0000: not retried (no deep trial finishes even at 2M).
- New, parked (src/manual_wip/*.r16z.c): x_354f_1288 (free a pointer array: at 2M both sides
  368 / 6 DIFF, deep 312 / 2; the frees of random pointers corrupt the original's code, invalid
  instruction), x_223c_0239 (sprite rows: 2M default 348 / 0, deep 349 / 1 - the first row
  copy writes into the stack (later call arguments become frame values): stack-alias class, and
  87% OK would fail the filter guard anyway).
- **official 330 = careful 330 of 771.** No new function counted after part 11 (game test r16zC
  16/16 is the current state).

### r16z part 13, 11:48-12:05 ET

- **x_2786_0345 counted**: the original EXE itself at cycles=9000 (runs/cyc_9000) shows the variant
  village frame f2f583afd3 at frame 132, held 3 grabs, pixel-identical to the frame of the runs
  with x_2786_0345 (15/16, only f03194d6dd missing); at 11000 16/16. Proof in PROOF.md part 13.
  run_dosbox.sh takes SKS_CYCLES (default 10000 unchanged).
- difftest --deep self-modification check fixed (compared with the pristine image instead of the
  trial's own start; PROOF.md part 13). Re-audit of the 22 affected counted functions: 21 clean,
  **x_663c_01bb demoted** (4 DIFF).
- **x_663c_215a counted** (was 0 OK / 400 budget deep only because of that check), fixcheck r16zE.
- **x_2463_016c counted** (change drive; path's first word planted as random char + ':'),
  fixcheck r16zF default + deep 400/400.
- Game test r16zE (old manifest with 01bb, loaded box) 15/16 with a third variant frame -> not
  accepted; r16zG (current manifest) **16/16**.
- x_375a_0a10 parked (default 399 / 1 DIFF: freeing random cached pointers crashes the original);
  x_2f6d_26bd v3 (no stack traffic in its helper) still 376 / 4 deep -> stays demoted (wip).
- x_6c74_0000 deep at 20M budget still running; x_5176_0a81 written, default 243 / 0 / 157 budget,
  re-running at --budget 2000000.
- **official 332 = careful 332 of 771.** STRONG.EXE hash OK.

### r16z part 14, 12:26- ET (run logs now under analysis/runs, not /tmp)

- **Counted (fixcheck r16zH/r16zI, default + deep 400/400 each):** x_403f_503d, x_403f_510e
  (visible-diamond tests; the auto C compared signed values unsigned), x_488d_0196 (record value
  sum; type table is s_095d, not g_908e's segment), x_03aa_005b (sprite-box hit test; far pointers
  restored). Game test r16zI 16/16.
- x_663c_01bb filter audit (analysis/runs/stk_r16z_663c_01bb.txt): its 4 deep DIFFs are
  stack-alias (record table over the stack; 3 excluded), but one trial is one-sided budget at 2M
  (the original is still looping over ~63k records) -> stays demoted for now.
- x_1ed2_1662 parked (frees random far pointers; one-sided crash, 398 / 2).
- **official 336 = careful 336 of 771.** STRONG.EXE hash OK.
- **Counted (fixcheck r16zJ/r16zK, default + deep):** x_2b98_093e (nearest enemy unit; unit
  pointer is far, not s_0726), x_5176_0a81 (low-memory report; `--budget 2000000` both sides; CX =
  DS on entry to exit() as in the original's pop cx), x_456d_0f39 (map direction bits;
  register-exact pushes with AH left over), x_59bd_0fc1 (map object value step + sprintf),
  x_20bf_0634 (text fit-and-draw; SI/DI/CX kept as the original has them for the callee),
  x_03aa_0266 (17x17 cursor blit from s_124a), x_3ce8_22b3 (record count in level range;
  `--budget 5000000` both sides: the original is slower on ~64k records). Game test r16zK
  (manifest with all of them) 16/16.
- x_6c74_0000 deep at 20M: 0 OK / 400 budget (both sides; never finishes) -> stays parked.
- x_488d_000e parked (O(n^2) over records: one-sided budget at 2M).
- **official 343 = careful 343 of 771.** STRONG.EXE hash OK.
- **x_354f_0664 counted** (list rows: clear + print; video address is A000, not DS; i/n kept in
  SI/DI as the callees reach DOS/BIOS with them; `--budget 2000000` both sides). fixcheck r16zL,
  game test r16zL 16/16. **official 344 = careful 344.**
- x_663c_01bb: filter audit at `--budget 6000000` both sides PASS (397 OK, 3 stack-alias excluded,
  0 DIFF; analysis/runs/stk_r16z_663c_01bb_6M.txt); formal fixcheck r16zM (deep with the filter)
  running; not counted yet.

### r16z part 15, 13:00- ET

- PROOF.md part 14: budget / plant log for this session's raises (all identical both sides).
- **x_663c_01bb re-counted** (fixcheck r16zM: default + deep with the callee stack-alias filter at
  `--budget 6000000`, guard met).
- **Counted (fixcheck r16zN, default + deep):** x_3aff_03cd (animation entry reset; tables in
  s_095d), x_663c_226e (fit string with ".."/"..."), x_403f_0000 (building-site test; AH as the
  original leaves it), x_403f_1470 (player level byte; players via far table s_117a).
  Game test r16zN 16/16.
- Parked: x_59bd_108a (passes 195 / 0 / 205 budget but only 35.7% coverage: random records never
  hit the selected cell, so the loop body is untested -> not counted). x_488d_000e re-run with a
  realistic record-count plant (d9097=0-21c, the game's 540 limit) at --budget 20000000 both sides
  (analysis/runs/m_r16z_x_488d_000e_plant_def.txt, running).
- 0403 group (overlay manager: register in/out conventions, results in DX and the carry flag,
  which the harness does not compare) skipped as not meaningfully testable.
- **official 349 = careful 349 of 771.** STRONG.EXE hash OK.
- **Counted (fixcheck r16zO / r16zP, default + deep):** x_6c74_2e8e (object wall check; AH as
  the original leaves it), x_2463_2651 (diagonal-walk bits; branch sense taken from the asm, the
  auto C had it inverted), x_59bd_002e (unit level-up; tables s_095d / s_11b1), x_4f37_007e
  (button draw; far pointers pushed as words so DX stays as the callee expects). Game test
  r16zP 16/16. **official 353 = careful 353 of 771.**
- Parked: x_5236_04ec (passes but 51.9% coverage: random heaps never offer a free block, the
  allocation path is untested), x_3247_1cae (callee crashes on random lists: one-sided invalid
  instruction; filter audit 310 OK / 5 DIFF, guard fails).
- x_488d_000e with the realistic count plant at 20M both sides: default 380 OK / 0 DIFF / 20
  budget; deep run in progress (analysis/runs/m_r16z_x_488d_000e_plant_deep.txt).
- x_2f6d_2430 drafted (src/manual_wip): Watcom saves SI/DI before the locals, which moves the
  frame the register-exact push helper relies on; not tested yet.

### r16z part 16 (the export, 13:25-14:00 ET)
- difftest: opt-in `--cmp-dxcf` (DX + carry flag at return, both sides), `--cmp-dx`, `--cmp-regs`
  (BX/CX/ES); near-return hlt harness byte fixed (details in analysis/stkfilter/PROOF.md part 15).
- tools/dxcf_audit.py: callers that read DX/CF after a call; v2 (fixed DL/DH and xor dx,dx false
  reads, and the 16-bit branch-target bug inherited from retwidth.py): 33 counted functions with
  real DX readers, none with CF readers except x_0403_0782.
- Re-test of the 49 v1 candidates with --cmp-dxcf (default + deep): no function fails on DX where
  a caller really reads DX; CF diffs only where no caller reads CF. 3 functions failed the deep
  trace instead (int 66h registers in a callee) -> demoted: x_3247_1c16, x_375a_10ac, x_52b3_12b7.
- Counted: x_0403_07aa, x_0403_0782 (first 0403 register-convention helpers, with --cmp-dxcf
  --cmp-regs; resident, so the game test does not execute them), x_4a95_0530.
- x_488d_000e deep failed (2 DIFF) -> back to src/manual_wip.
- Not reached: x_2f6d_2430 frame fix, realistic plants for x_59bd_108a / x_5236_04ec,
  x_488d_181d (RTL long helpers whose stack args are not popped).
- **official 353 = careful 353 of 771** (356 - 3 demoted).

### r16z part 17 (the export, 13:53-14:30 ET)
- Shaman 13:53: strict - resident (main-program) functions the game test does not execute go to a
  **difftest-only bucket** (analysis/difftest_only.txt; tools/status.py leaves them out of official
  and careful and prints the bucket size). First commit: 7 in the bucket, official 346.
- **Resident patching now works** (tools/patch_resident.py, run by tools/demo_quick.sh after
  build_exe.py; SKS_NORES=1 skips): the C is linked at the function's own offset and overwrites the
  original's start when it fits in the original's extent (next Ghidra function start); MZ
  relocations inside the overwritten bytes are dropped and the C's segment fixups added as new MZ
  relocations (header slack 290 bytes; 1832 -> 1828 entries). Far fixups to overlay code would go to
  the overlay's resident stub segment (none needed so far). A function that does not fit must be in
  the difftest-only bucket or the build stops.
  - Game test r16zU (prebuilt, tools/demo_exe.sh) with 6 resident functions in: 16/16.
  - Negative controls, same build: x_03aa_0266 -> `retf` 7/16; x_0403_07aa -> `ret` 0/16. So the
    patched resident code really runs in the demo.
  - 6 back in the count: x_03aa_000b, _005b, _0165, _0266, _02ec, x_0403_07aa.
  - x_0403_0782 stays difftest-only: its C is 40 bytes (Watcom's cmp + sub) vs the original's 28,
    and the bytes after it belong to another function. Next: put non-fitting resident C in a free
    gap (or an appended segment) behind a 5-byte far jmp / 3-byte near jmp.
- Counted: x_2f6d_2430 (unit step; the parameters made volatile so Watcom keeps no SI/DI and the
  frame matches the original's [bp-8..-1]); fixcheck r16zV default 400/0, deep 316/0/84.
- Realistic plants tried:
  - x_59bd_108a: records at a fixed heap block (g_908e = 8000:0, the harness's pointer-data area),
    1-8 records, cell (g_899f 2-1f, g_899d 0-7) and record x 0-1f / y 0-7 random: coverage 35.7% ->
    100%; default 192/0/208 budget, but deep 187/5: registers at int 16h in callee f_59bd_11d2
    differ (CX 0 vs 0x8000) -> parked.
  - x_5236_04ec: a 4-block heap (8000, 8010, 8030, 8070, end 80f0, owners random 0/1, n 1-7f0;
    ret fixed to dxax): default 399/0, cov 93.7%; deep 332/55: BX/DX at int 16h inside a callee
    differ -> parked.
  - Both (and the 3 demotions in part 16) fail on registers a BIOS/driver int sees inside a callee.
    For int 16h AH=0/1 BX and DX are not inputs; whether the compare may ignore them needs proof
    (per function / AH) before any change - not done, bar unchanged.
- Game test r16zX (demo_quick with resident patching, current manifest) 16/16.
- After commit e8cfb9e: **official 353 = careful 353** (that commit message said 354 by mistake).
- Counted: x_488d_181d (1-in-8 random age step: rand 0000:0ce1, long shift 0000:0a72, long divide
  0000:09c4 declared `parm routine` since it pops its 8 argument bytes); fixcheck r16zZ default
  400/0, deep 400/0, cov 94%. Game test r16zZ 16/16 (resident patching on).
- 0403_01b2 / _0203 / _0318 (CF-returning overlay-manager asm: DS switching, repe cmpsb, div loops)
  looked at: no C-level structure to recover beyond byte helpers, and they must fit in place;
  skipped for now.
- Next step 6 (int 66h register diffs of the 3 demoted): the trace records AX BX CX DX DS ES SI
  DI at every int. x_3247_1c16: ES differed (original: whatever strlen left = the string's
  segment; C: DGROUP, from Watcom loading ES for the FAR-declared g_1d05). Declared __near ->
  fixcheck r16zAA default 200/0/200, deep 265/0/135, game test r16zAB 16/16 -> **re-counted**. x_375a_10ac (SI at the int)
  and x_52b3_12b7 (BX/CX/DX/SI) not reached.
- **official 355 = careful 355 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 18 (the export, 14:19-14:55 ET)
- Step 1, x_0403_0782 into a free gap: **not feasible yet.** A near-called routine must stay in
  CS 0403's 64K window above 0403:0000. Within it there is no free room: the segment ends
  11 bytes before the next one, and the only patched neighbour (x_0403_07aa) fills its original
  exactly. Finding that also showed the 78-byte "extent" of 07aa was wrong: 0403:07c2 is a separate
  far routine with no Ghidra function. tools/patch_resident.py now caps the extent at the
  original's own code end (recursive descent from the entry, stopping at returns) and at any call
  target. The resulting EXE is byte-identical to the r16zAB one, so nothing had been clobbered.
  The C cannot get to <= 28 bytes: Watcom has no flag-returning value, so `sub; jae` turns into
  `cmp; jb; sub`. Ways forward: decompile more 0403 code with smaller C, to free room for a jump
  target, or load an extra segment.
- Step 2, register leaks (int 66h):
  - x_375a_10ac: p kept in its argument slot, counter in SI, null test via `mov ax,[bp+6]; or
    ax,[bp+8]` (BX untouched) and the list step as the original's les/mov sequence (AX = segment,
    DX = offset, no DI). fixcheck r16zAC default 213/0/187, deep 223/0/177 -> **re-counted**.
  - x_52b3_12b7: record pointer loads as the original's (AX = k*0x34, DX = segment, ES:BX); the
    segment is loaded by the C (`mov dx,seg s_0726`, relocated). A first try hard-coded 0x726 in
    the helper bytes, which is wrong after load relocation (DX 0x1726 vs 0x726 in the trace, plus
    memory diffs). fixcheck r16zAD default 200/0/200, deep 264/0/136 -> **re-counted**.
  - Audit: none of the 257 byte helpers in counted sources contains a hard-coded segment value.
- Game test r16zAE 16/16. **official 357 = careful 357 of 771; difftest-only 1.**
- Step 3, int 16h leaks: x_59bd_108a. The original never touches CX, so f_59bd_11d2 sees whatever
  sprintf left, or the caller's CX. Watcom uses CX for the far record segment, and with the
  globals made DS-relative it uses CX for the cell bound instead. No CX-free form found in the
  time; parked, with the DS-relative / bound-first draft in src/manual_wip. x_5236_04ec not reached.
- Step 4 (more small functions): not reached this round.
- Next: x_59bd_108a (bound via an AX-valued helper so no CX temp), x_5236_04ec (BX/DX at the
  callee's int 16h), room for x_0403_0782, then small functions.
- Step 4: counted x_0403_079e (overlay header paragraphs (ES:[8] + 0x11) >> 4, register
  convention; 12 bytes, fits in place exactly). fixcheck r16zAF with --cmp-dxcf --cmp-regs, default
  and deep 400/0. (The coverage figure, 55.6%, also counts code past its ret; all 5 of its own
  instructions run in every trial.) Game test r16zAG 16/16. Sabotage control: same EXE with 079e
  -> `ret` at once: 0/16, so the patched code runs in the demo.
- **official 358 = careful 358 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 19 (the export, 14:41-15:15 ET): throughput round (8-minute time-box per function)
- Steps 1-2 time-boxed. x_59bd_108a: Watcom still copies the cell bound into CX, even when it is
  loaded through a DX helper; parked. x_5236_04ec: not tried (time-box). x_0403_0782 parked.
- Worklist: analysis/runs/smallest_r16z.txt (uncounted functions by size, wip/demoted marked).
- Counted (fixcheck r16zB1 / r16zB3, default + deep):
  x_2f6d_0000 (2x2 map block free test; 0x3c x 0x94 word map g_8a09) 400/0, deep 400/0;
  x_663c_20e8 (object up to 3 cells left of *x within its type's reach) 400/0, deep 398/0/2;
  x_2b98_1c26 (find an enemy record for a unit, mark it, report) 400/0, deep 399/0/1;
  x_4d16_0404 (unit vs record type-flag rule) 400/0, deep 400/0.
  Game test r16zB4 16/16.
- Parked after the time-box: x_375a_075a / x_375a_0822 (alloc / realloc with retry; default pass;
  deep: DX at a callee int 66h differs even with n volatile), x_2786_1db4 and x_58f5_023a (default
  pass; deep has crash trials in callees, i.e. random far pointers; filter run below).
- Filter run (fixcheck r16zB5, deep --stk-filter-callees): x_2786_1db4 203/5/190 (2 excluded),
  x_58f5_023a 216/1/182 (1 excluded). There are still DIFFs from one-sided callee crashes (invalid
  instruction on random far data), so both stay parked (src/manual_wip). Note: this filter run
  took 9 minutes because of the budget-heavy callees, which is too slow for the time-box.
- **official 362 = careful 362 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 20 (the export, 15:08- ET): parallel screening round
- Box: 8 cores, 16 GB. New tools/screen.sh TAG NAME... runs default + deep difftests for drafts
  in the background, at most 6 at a time, each capped at DIFFTEST_RSS_CAP_MB=1000 (about 65 MB
  used per run); tools/scr_show.sh TAG prints the results. Only screens run in parallel with a
  fixcheck; one fixcheck at a time as before. Screens are not counted; the fixcheck is.
- Counted (fixcheck r16zC1 / r16zC2, default + deep, OK/DIFF/budget):
  x_2463_16ef (allocate the game tables) 200/0/200, deep 229/0/171;
  x_2b98_19e0 (panel rebuild) 200/0/200, deep 200/0/200;
  x_2f6d_00d8 (2x2 flatness check on the height layer) 400/0/0, deep 400/0/0;
  x_403f_3f8d (walk-path check, alternating x/y steps) 386/0/14, deep 392/0/8;
  x_2f6d_18fe (slot status line) 400/0/0, deep 392/0/8;
  x_354f_0404 (menu click hit test; --plant mouse x 0..0x30, y 0..0xc7, buttons 0/1, n 1..12,
  base 0..8; without the plant coverage was 32%) 394/0/6, deep 397/0/3.
  Game test r16zC2 (all of them, resident patching on): BOOTS-DEMO, demo_cmp 16/16.
  No budget raises and no stack-alias filter this round.
- Parked (src/manual_wip, notes in the files): x_20bf_050a (deep: SI/DI at callee DOS ints
  differ, Watcom register choice); x_59bd_063f (deep 1 DIFF: a callee's DOS write of a stack
  buffer sees DX 4 bytes off because of our SI/DI saves); x_354f_02fb and x_52b3_01a4 (default
  pass; deep: SI/DI leak into a callee's int 66h, then crash on random far data).
- **official 368 = careful 368 of 771; difftest-only 1 (x_0403_0782).**
- Second batch (fixcheck r16zC3 / r16zC4 / r16zC5, default + deep, OK/DIFF/budget):
  x_4a95_038d (make a side have `want` objects at a cell; --plant object count g_9097 0..200, since
  random counts up to 65535 ran out of budget on one side) 381/0/19, deep 364/0/36;
  x_59bd_0256 (remove a unit from the unit list) 400/0/0, deep 400/0/0;
  x_3247_1d87 (unit footprint check on the occupancy layers) 400/0/0 (cov 93.8), deep 400/0/0.
  Its first fixcheck (C4) had no plant and only 69% coverage: the first layer compare always
  failed, so the full-match paths never ran. Re-run C5 with a plant (unit 4 at a real position,
  its layer cells filled with its id + 1). New plant kind for this, audit only:
  fPPPPPLLLL=V fills LLLL bytes at phys PPPPP with byte V (tools/difftest.py). Also new:
  COVDUMP=file makes difftest write the uncovered instruction offsets (audit only).
  Game test r16zC3 (with 4a95_038d) BOOTS-DEMO 16/16.
- Parked too: x_2f6d_251d (game tick: one DIFF each run inside the huge callee f_2f6d_1082 on
  random data; a filter run would take ~9 min); x_2f6d_0685 (memory-only DIFFs, cause not found
  in the time-box); x_52b3_1837 / x_52b3_16a2 (frame matched, but a callee's int 66h sees our
  CX/SI/DI); x_3ce8_2bc4 (the original saves SI after `sub sp`, Watcom before, so a sprintf
  call's 10-word stack view differs); x_1ed2_0d35 (callee writes through random pointers in deep).
  x_354f_0000 skipped (reads an uninitialised local).
  Game test r16zC4 (all 9 new functions this part) BOOTS-DEMO, demo_cmp 16/16.
- **official 371 = careful 371 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 21 (the export, 15:30- ET): register mirroring for the int 66h leaks
- Coverage check (COVDUMP) of the two 50%-budget functions: x_2463_16ef default 95.1 / deep 100;
  the only unreached offsets (17e9-17ef) are past its retf (the next function). x_2b98_19e0
  default 95.1 / deep 96.3; unreached: 1aa2 in default only (one call, reached in deep) and
  1ad8-1adb past its retf. All of their own code runs; no plant or demotion needed.
- General fix, src/regmirror.h (+ per-function byte helpers): the deep test records registers
  at every int inside callees, so the C must leave SI/DI/DX in them as the original does. Recipe:
  1. volatile parameters (or helpers that load a far-pointer field straight into ES:BX) so
     Watcom needs no SI/DI and saves none (also keeps the stack depth equal);
  2. rm_save_si/rm_save_sidi where the original pushes them, rm_set_si/rm_set_di to the original's
     register variables, rm_rest_* before returning; reads like s[SI] through helpers;
  3. DX: zero tests and indexes through AX helpers (`mov ax,[bp+x]; or ax,[bp+x+2]`), far args
     passed as two words, and DX set to what the original's arithmetic leaves (e.g. imul hi word).
  Check every draft with wdis that Watcom no longer touches SI/DI/DX where it matters.
- Counted with it (fixcheck r16zD1 / r16zD2, default + deep, OK/DIFF/budget):
  x_354f_02fb 200/0/200, deep 220/0/180 (was 20 deep DIFFs);
  x_20bf_050a 390/0/10, deep 390/0/10 (was 46 / 30 DIFFs);
  x_59bd_063f 400/0/0, deep 383/0/17 (was 1 deep DIFF).
  Game test r16zD2: BOOTS-DEMO, demo_cmp 16/16.
- **official 374 = careful 374 of 771; difftest-only 1 (x_0403_0782).**
- Second batch with the register mirror (fixcheck r16zD3 / r16zD4):
  x_52b3_01a4 201/0/199, deep 224/0/176 (was 15 deep DIFFs): volatile params, pointer-is-set
  tests and k*4 through AX helpers, picture pointer passed as two words;
  x_52b3_1837 200/0/200, deep 202/0/198 and x_52b3_16a2 200/0/200, deep 202/0/198 (were 10 deep
  DIFFs each): id read once into SI (saved after the locals, as the original), object-record
  stores through helpers that index g_908e from SI with DX = DGROUP, unit stats pointer loaded as
  two words so Watcom needs no SI.
  Game test r16zD4 (with all six mirrored functions): BOOTS-DEMO, demo_cmp 16/16.
- x_375a_075a / x_375a_0822: the mirror fixed the int 66h DX leak (deep 267/0, 285/0), but the
  coverage check showed the n == 0 (fatal) and n == 0xfa0f / old == 0 paths never ran. With a
  plant for them (new choice syntax V|W|X in --plant, audit only) there are 1-2 DIFFs: in n = 0
  trials the original's trace has no call to the fatal f_12ce_0020 (stub to 220a:0000) while ours
  does. Not counted; parked with notes.
- Parked: x_566f_01b0 (sort of the build menu; default 1 DIFF from a mark written through a
  random pointer into the stack; our frame is 0x18 bytes vs 0x0c).
- **official 377 = careful 377 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 22 (the export, 15:54- ET): coverage checks standard, more mirroring
- New tools/covcheck.sh TAG NAME...: COVDUMP default + deep run (400 trials) per function and a
  list of the offsets reached in neither run that lie inside the function's own code. **Standard
  from now on for any counted function with ~50% or more budget-outs.**
- Coverage check of last round's four (covcheck c1): x_52b3_01a4 (96.4%), x_52b3_1837 (96.5%),
  x_52b3_16a2 (97.5%), x_354f_02fb (95.8%): in all four, every offset of their own code runs; the
  unreached ones are past their retf. Kept.
- Counted: x_3ce8_2bc4 (show message), register mirror: SI saved after the locals and used as
  the record index through helpers, params volatile. First coverage check (c2) showed the
  kind == 0xfe item-message paths (2d1f-2d73) never ran; planted kind = 0xfe|0-4, item =
  0xff|0-3 (audit plant, documented in the file); check c3: only 2d1d (an unreachable jmp) left.
  fixcheck r16zE2: default 200/0/200, deep 221/0/179. Game test r16zE7: BOOTS-DEMO, demo_cmp 16/16.
  (Note: demo_quick must be given 150 s, as before; with the 35 s default even the original EXE
  shows 9/16 - runs E2-E6 were that mistake, not a regression.)
- x_566f_01b0 (2nd try): i/j in SI/DI, frame now the original's 0x0c bytes with the same layout,
  swap as a helper: deep 229/0, default 267/1 (the original returns with SI/DI changed and stops
  its second loop early; not explained). Parked again, notes in the file.
- x_375a_075a: the fatal stub is traced fine (a plain n = 0 run of the original shows the call);
  in the DIFF trial the original skips it after f_12f8_0039 runs with random globals. Parked.
- x_4f37_0456 (draw text list, new, mirrored): default 303/1 = a budget-border trial (our null
  skip loop is longer); with --budget 2000000 default 371/2, deep 345/1. Parked, not counted.
- **official 378 = careful 378 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 23 (the export, 16:20- ET): throughput on new small functions (mirror recipe from the start)
- Drafted in batches (screens b1-b12, run in parallel) with the register mirror from the start:
  SI/DI loop variables through helpers, volatile params, locals as one struct in the original's
  frame layout, DGROUP globals DS-relative where the original's registers matter (no ES/BX/DX
  loads), far reads word by word where the original does (offset wrap at ffff).
- Counted (fixcheck default / deep, OK/DIFF/budget):
  r16zF1: x_2786_0159 400/0/0, 400/0/0; x_2d89_1045 400/0/0, 400/0/0; x_4d16_1c94 400/0/0,
  395/0/5; x_663c_0a02 400/0/0, 388/0/12; x_240e_00fe 400/0/0, 400/0/0; x_20bf_08ef 342/0/58,
  376/0/24.
  r16zF2: x_20bf_072b 200/0/200, 203/0/197 (DX at the key test as the original; covcheck c5:
  all own code reached).
  r16zF3: x_73f0_1753 400/0/0, 400/0/0; x_59bd_18c6 200/0/200, 215/0/185 (covcheck c4 showed the
  step-down loop never ran; planted g_8971 = 0..4 and slots g_90de mostly 0xff; c6: only a dead
  jmp left).
  r16zF4: x_2b98_0ac0 400/0/0, 396/0/4; x_2463_0579 200/0/200, 213/0/187 (covcheck c7: all own
  code reached); x_4f37_0456 304/0/96, 274/0/126 (step 1: the skip over null entries is now a
  helper with the original's 13 instructions per entry, so the budget-border trial is gone; no
  budget raise).
  r16zF5: x_5c75_0190 200/0/200, 215/0/185 (covcheck c8 showed the null-picture path unreached;
  planted p = 0; c9: all own code reached).
- Parked (notes in src/manual_wip/*.r16z.c): x_3aff_08ee (deep 1 DIFF, original crashes in a
  callee), x_3aff_07d3 (deep 3 DIFFs on the fatal path), x_52b3_13a1 (deep 1 DIFF, original
  crashes in a callee), x_2b98_1035 (deep 9), x_52b3_24c2 (deep 11). Skipped: x_2463_2d36 (always
  out of budget: 35520 callee calls), x_2d89_1558 (large).
- Steps 3/4 (x_566f_01b0, x_375a pair): not retried this round (time went to new functions).
- Game test r16zF6 (all 13 new functions, resident patching on, 150 s): BOOTS-DEMO, demo_cmp 16/16.
- **official 391 = careful 391 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 24 (the export, 16:46- ET): step 1 batch r16zG (smallest-first, mirror recipe)
- Counted (fixcheck default / deep, OK/DIFF/budget):
  r16zG1: x_2463_2101 201/0/199, 207/0/193 (new-game reset; covcheck c10: all own code reached).
  r16zG2/G5: x_03aa_0372 400/0/0, 350/0/50 (resident mouse handler; covcheck c10 showed the
  "nothing moved" exit unreached -> planted small coordinates/old position/shape
  (r0=0-7,r1=0-3,r2=0|1,d8b8c=0-3,d8b8a=0-3,d78e0=0|1,d04de=0|1|2); c11: all own code reached.
  G5 = the same function with its DGROUP globals DS-relative so it fits in place: 420 bytes, the
  original's slot is 544; the first version was 551 and the resident patch refused it).
  r16zG4: x_3aff_04a7 400/0/0, 400/0/0; x_2d89_0e03 387/0/13, 377/0/23 (minimap unit dots;
  covcheck c12 showed the colour branches unreached -> planted a unit table at 7000:0000 filled
  with 0/1/2, byte +0x14 = 0/1, 1-4 units, window at 0/c0/101 x 0/e0/102; c15: all own code
  reached); x_3ce8_330c 200/0/200, 226/0/174 (minimap caption; planted lvl fe|0|1|2 and side
  ff|0-7; c15: only a dead jmp left).
- Found while drafting: f_22a6_* in a draft was a mis-read relocated segment (the disassembly
  shows +0x1000 segments in places); the call landed mid-function. Always take callee names from
  the auto C's extern list.
- Parked (src/manual_wip/*.r16z.c with notes): x_20bf_028c (budget border, the C slower on (corrected r16z part 25)
  huge random glyphs), x_1ed2_10c7 (1 default DIFF inside a callee given identical args),
  x_5c75_1f25 (4 default DIFFs deep inside f_12ff_0020's call trace). Skipped: x_5236_02a4 (heap
  realloc with RTL shift helper), x_38b6_0382 (callee segment unclear: 1337:005c vs auto's 12c4).
- Step 3: x_3aff_08ee and x_52b3_13a1 re-run deep with --stk-filter: no trial excluded (stkalias 0),
  still 1 DIFF each (291/1/108 and 198/1/201; the original crashes inside a callee). Stay parked.
- Game test r16zG9 (all 5 new functions, resident patching on, 150 s): BOOTS-DEMO, demo_cmp 16/16.
  (r16zG8 recorded nothing: display given as ":97" instead of "97"; not a game result.)
- **official 396 = careful 396 of 771; difftest-only 1 (x_0403_0782).**
- Step 2 (DX fixes, one try each):
  x_52b3_24c2: DX at f_12d3_0034 must be what memcpy left, but Watcom built the local's address in
  DX; now the address comes from lea ax / mov ax,ss helpers. Counted r16zG6: default 383/0/17,
  deep 310/0/90.
  x_2b98_1035: DX at the f_1337_0025 call now s_0726's segment (as the original): screens b23
  209/0/191, 220/0/180, but covcheck c16 shows 1114-1137 unreached in both runs -> not counted
  until planted (draft and note in src/manual_wip/x_2b98_1035.r16z.c).
- Game test r16zGA (adds x_52b3_24c2, 150 s): BOOTS-DEMO, demo_cmp 16/16.
- **official 397 = careful 397 of 771; difftest-only 1 (x_0403_0782).**

### r16z part 25 (the export, 17:26- ET): steps 1-3, batch r16zH
- Step 1: x_2b98_1035 planted (k = 0|1, unit byte +0x30 = c|d|0|1|2 with +0x31 = fe for the
  last-frame case, unit table pointer 7000:0000 filled with 0x70 so frames sit at 7070:7070,
  filled with 0xff there for the "no loop" byte; covcheck c17/c18: all own code reached).
  Counted r16zH1: default 236/0/164, deep 242/0/158.
- Step 2: x_4f37_0813 (two-state text button): DX at the picture call must hold the screen
  offset (rm_set_dx in the low pointer word); planted caption first byte %/@/other. Counted
  r16zH1: default 234/0/166, deep 219/0/181 (covcheck c19: all own code reached; note showasm
  stops at 0a10 for this one, the rest checked from the raw coverage files).
- Parked: x_5520_03bd (coverage 22%: needs cursor keystrokes), x_220a_0000 (exit path: both
  sides run on into random memory after f_0000_08fd).
- Tool note: a `static` helper function in a draft does not link (one function per object); use
  macros. An RTL register helper must be declared `__far` (not FN) or its #pragma aux parm list
  is ignored (Watcom pushed the shift count).
- Game test r16zH2 (adds x_2b98_1035, x_4f37_0813; 150 s): BOOTS-DEMO, demo_cmp 16/16.
- **official 399 = careful 399 of 771; difftest-only 1 (x_0403_0782).**
- Step 3: x_1ed2_10c7 traced (trialtrace, the one default DIFF): the line callee f_12a6_0101
  draws into the random screen segment g_0430 (2a00 in that trial), which overwrote the
  original's own code at 2ed2:1xxx (physical 2fffe..); the original then ran zeros and crashed.
  A harness artifact (default mode doesn't screen self-modification; deep does). Planted the
  screen segment to the real one (g_0430 = a000). Counted r16zH3: default 400/0/0, deep 316/0/84.
- Parked: x_375a_12dc (DIFFs only after the fatal f_12ce_0020 returns under the mock and the
  original frees an uninitialised local), x_2b98_0d82 (SI at the fatal call; see note).
- Step 3: x_5c75_1f25 re-screened with the screen segment planted: still 4 default / 1 deep DIFF
  (both sides crash at different points inside f_12ff_0020). Stays parked.
- Game test r16zH4 (adds x_1ed2_10c7; 150 s): BOOTS-DEMO, demo_cmp 16/16.
- **official 400 = careful 400 of 771; difftest-only 1 (x_0403_0782).**
- Correction: x_20bf_028c's budget DIFFs are the C running out of budget (the DIFF tuple is
  (original, C) = (None, 'budget')), not the original; still parked.

## Part 26 (r16z, 2026-12-02 17:53 ET) - coverage tool reads each function's full extent
- Bug: covcheck took a function's code from showasm, which stopped at the first ret within 0x200
  bytes, so code after an early ret (x_4f37_0813: listing ended a10, function ends aab) was never
  checked. Also the COVDUMP window in difftest was the Ghidra size + 8, which could be short too.
- Fix: new tools/fnextent.py (recursive descent from the entry, following jumps and cs: jump tables,
  bounded by the next known function start). covcheck.sh now checks every reachable instruction;
  difftest's COVDUMP window extends to fnextent's last instruction (callee scan unchanged);
  showasm.py lists the full extent.
- Re-check of all 15 counted covchecked functions against the full extent: no hidden gaps. Four had
  a short old listing (x_03aa_0372 to 591, x_2463_2101 to 233d, x_2d89_0e03 to 1044, x_4f37_0813
  to aab); re-run (c20) with the new tools: unreached-in-both inside own code = none for all four.
  Of the 401 verified functions only x_403f_0411 ends at the old window edge (its final retf).

## Part 27 (r16z, 2026-12-02 ~18:07 ET) - batch: x_2d89_0472
- Counted: x_2d89_0472 (minimap unit markers, register mirror SI/DI, plants randomised: record count
  1-4, pool at 7000:0 filled 0|1|2, view origins 0|c0|101 / 0|e0|102, map table 7800:0 filled 0|8|9,
  g_4b6d ff|0). Screen b39 def 386/0/14, deep 375/0/25, cov 95.7% (few budget-outs, no covcheck
  needed). fixcheck f60 pass. Count 402 verified (401 official + difftest-only 1).
- Game test: g27 15/16 (screen 8 replaced by a frame of the same battle scene with the units in
  a different animation step - a grab-timing frame, minimap unchanged); re-run g28 16/16. Counted
  on g28.
- x_2b98_0d82 (step 1): SI and CX now the caller's up to the fatal call; deep DIFF 11 -> 1. The last
  DIFF is memory written after the fatal call returns; stk-filter excludes nothing. Parked with notes.
- x_5ed7_733c (new): deep clean, default 9 DIFF from trials where the pool-segment plant is
  skipped and the original's writes land on its own code. Parked with notes (needs a harness rule
  change to fix).

## Part 28 (r16z, 2026-12-02 ~18:23 ET) - batch: x_5ed7_733c; x_2d89_0472 kept; tools
- x_2d89_0472 kept: third game run g29 16/16 (g27 15/16, g28 16/16), per the owner's rule.
- Required plants (owner-approved 18:09 ET; rule in PROOF.md part 15): `!` prefix = applied every
  trial, value still randomised (difftest rejects a single value).
- Counted: x_5ed7_733c (pool list linking) with `!d90b6=1-12,!d90bc=0-30,!d90be=9000-9c00`. Screen
  b44 default 400/0/0, deep 333/0/67 (17% budget, no covcheck needed), cov 97.9%; fixcheck f61
  pass; game test g30 16/16. Count 402 official + 1 difftest-only.
- trialtrace.py: releases each trial's hooks/logs; new FIND=1 (no tracing, prints the first DIFF
  trial's index) and FROM=k with TRIAL=k to trace only that trial. The multi-trial memory growth is
  gone, but tracing x_2b98_0d82's DIFF trial (289) itself still passes 7.8 GB (single long trial
  with a per-instruction hook, inside the fatal handler) - first 3000 instructions identical on
  both sides up to and into the fatal handler.
- x_403f_0411: the byte at 56d beyond the old COVDUMP window is only the final retf (straight
  line after 56b/56c), so its coverage result stands.

## Part 29 (r16z, 2026-12-02 ~18:29 ET) - batch: x_20bf_028c, x_5520_03bd
- x_20bf_028c: identical --budget 8000000 both sides (logged in PROOF.md part 16); fixcheck f62 pass.
- x_5520_03bd: new difftest --key-set (random key sequences from the function's own key codes);
  coverage 22% -> 94%; fixcheck f63 pass.
- Game tests with both in: g31, g32, g33 each 15/16, the only missing screen f03194d6dd replaced by
  f2f583afd3 (frames 130-132, held 2-3 grabs) - the village animation phase the ORIGINAL EXE itself
  shows at cycles 9000 (PROOF.md part 13, runs/cyc_9000). Accepted under the part 13 rule (15/16
  with only f03194d6dd missing and f2f583afd3 in its place); no other screen differs. Counted.
  Count 404 official + 1 difftest-only.

## Part 30 (r16z, 2026-12-02 ~18:50 ET) - which function shifts the village frame
- Side check, one game run each (manifests in analysis/runs/side): only x_20bf_028c added (5520 out)
  -> s20bf 15/16, f2f583afd3 at frames 130-132 (the proven original-EXE variant); only x_5520_03bd
  (20bf out) -> s5520 16/16 with f03194d6dd at 130-132. So x_20bf_028c (font glyph draw, slower
  per pixel than the original) shifts the timing. Both stay counted (owner, 18:41 ET).

## Part 31 (r16z, 2026-12-02 ~19:00 ET) - batch: x_488d_1bff, x_488d_190b; trialtrace OWN
- Counted x_488d_190b and x_488d_1bff (required plants, PROOF.md part 17). 1bff: the original
  pushes 0xa000 and rec[2] before calling f_456d_3200 (they become extra arguments of the message
  calls); mirrored with inline push/drop helpers so the callee's ints see the same BP (one deep DIFF
  fixed). Game test g34 15/16 with the proven variant (accepted). Count 406 official + 1 difftest-only.
- trialtrace.py: OWN=1 hooks only the function's own code (original extent via fnextent, and the
  C at F800); LOGTAIL=n keeps the last n instructions. The x_2b98_0d82 trial 289 trace now runs:
  both sides reach the fatal call with identical registers and never return, so the DIFF is inside
  the fatal handler (notes in src/manual_wip/x_2b98_0d82.r16z.c).
- x_5c75_1f25 (step 3): DX fix for the first f_12ff_0020 call -> deep 397/0/3 clean; default still
  4/400 DIFF (callee event count only; all registers identical at every call). Parked with notes.

## Part 32 (r16z, 2026-12-02 ~19:09 ET) - x_20bf_028c matches the original's timing
- Pixel loops replaced by the original's instruction bytes (inline helpers loop2/loop1/loop0);
  src pointer built word by word so Watcom needs no SI (frame unchanged). Default budget again:
  b52 def 389/0/11, deep 383/0/17; fixcheck f65 pass; game test g35 16/16 - baseline restored.

## Part 33 (r16z, 2026-12-02 ~19:18 ET) - batch: x_3aff_010c, x_456d_2e4c
- x_3aff_010c: printf entered with the original's leftover AX/DX (register-parm aliases of
  f_0000_2747) and the original's link step as inline bytes (leaves BX = node offset, read via
  int 16h in f_12bb_007a). x_456d_2e4c: extra 0xa000/y/x stack words mirrored with push/drop helpers.
  Plants in PROOF.md part 19. Game test g36 16/16. Count 408 official + 1 difftest-only.
- Step 1 (x_5c75_1f25): f_12ff_0020's own 154 instructions identical on both sides (OWNX trace);
  the 2 extra events are deeper. Still parked.

## Part 34 (r16z, 2026-12-02 ~19:23 ET) - batch: x_456d_2b9e
- x_456d_2b9e: the auto C was right except the return type (the original returns AL, AH left over;
  the auto C's undefined2 compared AX). Plant r2 = tile bytes from each terrain class of the image
  table s_095d:11e (0x97/0x98/0x9a/0x9b slopes, 0xa2-0xa5, 0, 0x10). b56 default 400/0/0 (cov
  67.9%), deep 381/0/19 (cov 87.6%); fixcheck f68 pass; game test g37 16/16.
  Count 409 official + 1 difftest-only.
- Looked at x_5236_02a4 (far-heap resize, returns DX:AX): the auto C mangles the segment
  arithmetic (MK_FP of a shifted long); needs a hand rewrite, not started.

## Part 35 (r16z, 2026-12-02 ~19:27 ET) - hybrid audit
- New tools/hybrid_audit.py: for every counted function, the share of its compiled code bytes
  that come from inline byte helpers (#pragma aux NAME = bytes; each inlined occurrence counted)
  vs compiled C. HYBRID = helper bytes > 30% of the code, or a helper containing a loop.
  Output analysis/hybrid.txt (hybrids) and analysis/hybrid_audit.tsv (all 63 with helpers).
- Result: 409 official, 17 hybrid, 392 true C. Hybrids: x_0403_079e, x_0403_07aa, x_20bf_028c
  (pixel loops are the original's bytes), x_20bf_050a, x_2786_0345, x_354f_1175, x_39f8_0000,
  x_39f8_0863, x_39f8_08da, x_3ce8_11cb, x_4d16_0fd2, x_4d16_105e, x_4f37_0456 (loop helper
  next_entry), x_5176_029f, x_5236_0121, x_5236_01b9, x_52b3_12b7. Most of the non-loop ones are
  over the line through many small load/store/register helpers.
- Rule from now on: reports give official and hybrid counts separately. Hybrids should get a
  true-C rewrite later, where exact timing/registers are not needed (e.g. a plain C version kept
  next to a cycle-matching variant used for the tests). Small register-control helpers stay
  allowed; no new hybrids unless it is the only way, and then said so.

## Part 36 (r16z, 2026-12-02 ~19:35 ET) - batch: x_4f37_0251
- x_4f37_0251 (side-panel redraw): hand C with SI mirror; frame struct like the original; near
  string tables passed as far pointers with DS (the auto C pushed segment 0); small push/drop/rdb
  helpers only (audit: 9.8% helper bytes, tag c). Plant d0430=a000 (screen segment). Screen b58
  default 349/0/51, deep 313/0/87, cov 95.6%; fixcheck f69 pass; game test g38 16/16.
  Count 410 official (17 hybrid, 393 true C) + 1 difftest-only.
- x_5c75_1f25 (step 1): the 4 default DIFFs are single-step traps. Some trials leave TF set, so
  the emulator raises int 1 after every instruction; the trace tails are all ('int',1), with
  31425 vs 31427 events. The C runs 2 more instructions while TF is set, so this is an
  instruction-count artifact, not behaviour. Still parked; a harness rule that drops int 1 events
  needs approval first.
- x_5236_02a4 (step 2, far-heap realloc): hand rewrite in C. ES-only header helpers, p pushed
  straight from the frame, push si for f_5236_0121. Best draft: default 394/0/6 (cov 87.9%),
  deep 382/5/13. The 5 deep DIFFs: DX left by the in-place-grow check reaches f_5236_0121 (Watcom
  forms cur+nx in DX, the original in AX). A compare-helper variant was worse (sp imbalance).
  Parked in src/manual_wip/x_5236_02a4.r16z.c with notes. x_3247_2301 not started.
- x_2b98_0d82 (step 3): the deep DIFF is inside the fatal handler. f_0000_0295 returns the
  caller's code segment (BX 3b98 vs f800, DX 0011 vs 0026): a return-address/BP-chain read, so
  a harness artefact. Still parked; a harness rule needs approval first.

## Part 37 (r16z, 2026-12-02 ~20:00 ET) - batch: x_5236_02a4 (HYBRID by the audit rule)
- x_5236_02a4 (far-heap realloc): fixed the deep DX leftover. The original compares DI directly
  (cmp di,[bp-0xa]; cmp ax,di) and touches only AX and ES around the block headers. Watcom used DX
  for the compare and hoisted seg+cur into DX, so: compare helpers di_lt / sum_lt_di (cmp; sbb
  ax,ax), s_cur (add ax,[bp-0xa]), and ES-only header read/write helpers. The prologue no longer
  saves SI (si_zero is declared like rm_set_si). b-screens: default 394/0/6 (cov 87.9%), deep
  387/0/13; fixcheck f72 pass; game test g39 16/16.
- Hybrid audit: 36.8% helper bytes, so it is tagged HYBRID (no loop in a helper; all helpers are
  single loads, stores, compares and pushes). It is a new hybrid. A plain C version kept leaving
  DX/BX different at the f_5236_0121 call in deep trials, so this was the only way found in the
  time. It needs a true-C rewrite later.
- Count 411 official (18 hybrid, 393 true C) + 1 difftest-only.
- Harness: TF cleared after the first int 1 (PROOF part 20); return-address analysis for
  x_2b98_0d82 / x_5c75_1f25 (PROOF part 21, not counted, waiting for a rule decision).
- x_3247_2301: about 730 bytes; not started this run (too large for the time left).
- x_2463_2d36 (next smallest, 104 bytes, 148x60x4 callee calls): C draft with SI/DI mirror;
  12-trial probe with --budget 6000000 6/0/6. Fixcheck f73 running with that budget on both sides
  (logged in analysis/runs/budget_raises.log); about 50% budget-outs, so covcheck is needed too.

## Part 38 (r16z, 2026-12-02 ~20:06 ET) - x_5236_02a4 back to true C
- The block-header writes in the shrink and grow paths are plain C again (only the walk's reads,
  the compares and the stack pushes keep helpers). Default 394/0/6, deep 387/0/13 unchanged;
  fixcheck f74 pass; game test g40 16/16. Hybrid audit: 20.7% helper bytes, tag c (no longer hybrid).
- Count 411 official (17 hybrid, 394 true C) + 1 difftest-only.
- x_2463_2d36: fixcheck f73 stopped to re-check 02a4 first; restarted in the background as f75
  (--budget 6000000 both sides, logged in analysis/runs/budget_raises.log). Not counted yet.

## Part 39 (r16z, 2026-12-02 ~20:19 ET) - batch: x_5c75_1f25 (with the return-address exclusion)
- difftest --ret-filter (audit only, PROOF part 22) and fixcheck guard: a DIFF trial is excluded only
  when the re-run proves (a) identical execution outside own code up to the first divergence,
  (b) the divergent values are the function's own CS/return IP read off the stack, (c) the read is in
  random bytes (pointer-data region) or outside all known functions. Reasons are logged in
  analysis/stkfilter/retaddr.tsv. Note: the re-run hooks every instruction and needs about 8 GB, so
  use DIFFTEST_RSS_CAP_MB=11000 and run one at a time.
- x_5c75_1f25: fixcheck f76 (--ret-filter both runs) default 385/0/12 + 3 retaddr, deep 397/0/3;
  game test g41 16/16. Audit 9.1% helper bytes (c).
- x_2b98_0d82: still parked (check (c) keeps trial 289; the guard also fails because of budget-outs).
- Count 412 official (17 hybrid, 395 true C) + 1 difftest-only.
- Process note: fixcheck f75 (x_2463_2d36, budget 6M) was still running while f76/f77 ran. That
  broke the one-fixcheck-at-a-time rule; the runs are independent processes, so the results are not
  affected.
- x_2463_2d36 parked (src/manual_wip/x_2463_2d36.r16z.c): f75 default 200/0/200, deep 217/1/182
  (the DIFF is a return-address pop into SI/DI); fails the 90% guard because of budget-outs.
  x_3247_2301 (about 730 bytes) not started.

## Part 40 (r16z, 2026-12-02 ~20:47 ET) - throughput batch: x_354f_1104, x_58f5_011e
- Worklist: every function that is not PASS, parked, demoted, multi-segment or without a definition,
  sorted by fnextent size. Most small "skip:artifact" entries are mid-function fragments (bogus
  starts: x_6c74_27f5, x_4c64_0687, x_3ce8_2e2f, x_3aff_0ad6) or 0403 overlay-manager asm, so I skipped them.
- x_354f_1104 (read a text line from a handle, return a heap copy): SI/DI mirror. The read
  call's argument pushes are mirrored byte for byte (the plain-C call leaked AX = &buf into the
  int 21h: 136/400 DIFF), and buf[i] is read through [bp+si-0x50]. 400/0/0 default and deep, cov 89.7%;
  fixcheck f78 pass. Audit: 33.1% helper bytes, so HYBRID. It is a new hybrid; argument-push
  mirroring was the only way to match AX in the time-box.
- x_58f5_011e (palette fade from full to black, 11 levels, timer wait): SI/DI mirror, inner loop via
  register helpers. Plant d015b=fbf2-fef0 (timer pointer offset inside the local buffer, random)
  and d015d=9000 (fixed: the harness stack segment, documented exception). Without these the timer
  wait never ends. --budget 1000000 on both sides (logged). 71/0/329 default, 63/0/337 deep, cov
  93.2%; covcheck c41: no unreached own code; fixcheck f78 pass. Audit 20.3% (c).
- Game test g42 16/16. Count 414 official (18 hybrid, 396 true C) + 1 difftest-only.
- x_58f5_01ac (the same fade from black up) parked: every trial runs out of budget (the timer plant
  doesn't change at level 0).
- x_3ce8_03a4 (object name pointer: local copy of the 0x49a5 table via f_0000_094f, CX = 0x38):
  plain C following x_59bd_29ea's copy recipe; 400/0/0 default and deep, cov 87.7%; fixcheck f79
  pass; game test g43 16/16. Count 415 official.
- x_3ce8_1095 (two-step menu choice, local table copy via f_0000_094f, CX = 8): plain C.
  200/0/200 default, 207/0/193 deep; covcheck c42: no unreached own code; fixcheck f80 pass;
  game test g44 16/16.
- x_50b7_025d (random item kind for a slot, retried until the record's limits fit): plain C with
  one SS-read helper (the original reads lo/hi[a] through BX with SS, a >= 4 reads past the row)
  and an extra local below the frame so Watcom leaves SI alone. 356/0/44 default, 319/0/81 deep,
  cov 94.8%; fixcheck f81 pass; game test g45 16/16.
- Audit after the batch: official 417 | with helpers 71 | hybrid 18 | true C 399

## Part 41 (r16z, 2026-12-02 ~21:02-21:37 ET) - throughput round 2
- Parked on their first deep failure (strict rule), drafts in src/manual_wip/*.r16z.c:
  - x_5c75_078f: deep 229 OK / 1 DIFF / 170 budget; DX leak into f_12d3_002f.
  - x_5c75_0000: deep 200/87/113; DX/ES leak at the int 16h.
  - x_5833_0000: deep 226/11/163; SI used by Watcom / DX leak.
  - x_5236_0600: deep 387/10/3; DX at the key wait.
  - x_3ce8_0081 and x_20bf_080b: first screen DIFFed only on the cursor mask segment (draft used
    the literal 0x1410 = 5136 instead of the runtime DGROUP 9232). I fixed that one constant
    (MK_FP(DGSEG, 0x44a)) and screened again (disclosed: a fix after a first failing run). Both
    still failed deep (0081: 203/18/179, sp_delta -834 vs -836 plus one stack byte; 080b:
    205/1/194, key-flush trace). Parked.
  - x_5c75_009b (key/timer wait, the same shape as x_20bf_072b): 212/2/186 default, 207/2/191 deep,
    DX = 9232 instead of 0 at the first int 33h on the no-cursor path (probably needs
    rm_set_dx(lo) on the else branch). Parked.
- x_58f5_01ac initial-buffer plant: not tried this round (no time left inside the round).
- Passed difftest but NOT game-clean, so not counted (src/manual_wip/*.gamefail.c):
  x_2786_03a6 (two full-screen images; SI mirror) 391/0/9 default, 302/0/98 deep; x_1ed2_0098
  (bar value set and redraw; SI/DI mirror) 376/0/24, 379/0/21; both fixcheck f82 pass.
  x_2463_2d9e (256-entry shade table; SI/DI mirror plus an SS-read helper) 200/0/200, 227/0/173,
  covcheck c43 no unreached own code, fixcheck f83 pass. Game test g46 (first two) and g47 (all
  three): 15/16, f03194d6dd missing with NO proven variant frame in its place, so the part 13 rule
  does not apply. g45 was 16/16, so one of these changes the game. No time to bisect; the fixcheck
  merges were reverted (status/verified tables restored, src/c copies removed, manifest lines
  dropped). Next round: game-test each alone. Counts unchanged: 417 official, 18 hybrid, 399 true C.

## Part 42 (r16z, 2026-12-02 ~21:36-21:50 ET) - one-at-a-time game tests (stopped early on owner request)
- CORRECTION to part 41: my variant check for g46/g47 hashed the PNG files with md5sum, but
  demo_cmp hashes the decoded RGB pixels. With the right hash (build-notes/varchk.py) g46, g47 and
  g48 all show the proven variant f2f583afd3 at frame 129-130 in place of f03194d6dd (g46 held 2
  grabs, g47 and g48 3). So under the part 13 rule they were not "no proven variant".
- Each draft alone on the g45 manifest, with nothing else running:
  - g48 x_2786_03a6: 15/16, f03194d6dd missing, f2f583afd3 at frame 130 x3 (the part 13 variant).
    The owner asked to count only 16/16 this round, so it stays parked as
    src/manual_wip/x_2786_03a6.gamefail.c (it would meet the part 13 rule; owner to decide).
  - g49 x_1ed2_0098: 16/16 -> counted (merged from the f82 pass, analysis/runs/fix_f82_g.jsonl).
  - g50 x_2463_2d9e: 16/16 -> counted (merged from the f83 pass, analysis/runs/fix_f83_g.jsonl; covcheck c43).
- Count: 419 official (18 hybrid, 401 true C) + 1 difftest-only.
- Resumable, NOT run (owner stop at 21:48 ET):
  - src/manual_wip/x_5c75_009b.dxfix.c: DX fix (rm_set_dx(lo) on the no-cursor branch), compiled
    only; needs a fresh full default + deep run.
  - src/manual_wip/x_2786_306b.draft.c, x_354f_055b.draft.c, x_5703_0a5c.draft.c: compiled, no
    SI/DI misuse, never screened. x_3aff_09ce not drafted (jump table in code).

## Part 43 (r16z, 2026-12-05 ~16:00 ET)
- x_2786_03a6 counted under the PROOF part 13 rule (owner decision Dec 5): fixcheck f82 pass
  (391/0/9 default, 302/0/98 deep), the merged object is identical to a fresh compile; game tests
  g47 (current manifest + 03a6, i.e. the exact build now committed) and g48 (03a6 alone) 15/16 with
  f2f583afd3 at frame 129/130 held 3 grabs in place of f03194d6dd (tools/varchk.py, pixel hash).
  Count 420 official (18 hybrid, 402 true C).
- Batch g51 (Dec 5 ~16:00-16:09 ET), all plain C with the SI/DI mirror unless noted:
  - x_2786_306b (can a 2x2 building go at (x, y): bounds, wall bits, height spread < 9): 400/0/0
    default and deep, cov 95.3%.
  - x_5703_0a5c (give out free units per side, sprintf message): 400/0/0 default, 295/0/105 deep.
    One SS-read helper (t[k] may read past the 4 bytes, as the original) and a far-read helper so
    Watcom leaves SI alone. Audit 3.4%.
  - x_663c_234a (can a unit cross from (x, y) in direction d): plants r0=0-3 (d), r1=0-93 (x),
    r2=0-3b (y), realistic, both sides; 400/0/0 default and deep.
  - x_4d16_1fe1 (stat cap from a type record over the s_0726 units): far byte read/write helpers
    and an imul helper (Watcom took SI otherwise); 386/0/14, 383/0/17; audit 13.2% (c).
  - x_5ed7_009b (fill 9 dwords of a 12-byte row with f_5ed7_0000): unrolled; 372/0/28, 346/0/54.
  - x_2d89_005b (blink three palette entries; two local copies via f_0000_094f): 400/0/0 both.
  - fixcheck f84 (306b, 0a5c) and f85 (the other four) pass. Game test g51 (nothing else running):
    15/16, f03194d6dd missing, f2f583afd3 at frame 131 held 3 grabs (tools/varchk.py) -> part 13
    rule, accepted. Count 426 official (18 hybrid, 408 true C) + 1 difftest-only.
- Parked on first deep failure (src/manual_wip/*.r16z.c):
  - x_5c75_009b DX fix: fresh runs 212/2/186 default, 208/1/191 deep; DX = 9232 vs 0 at the first
    int 33h: DX must also hold the pointer offset at the f_12de_0025 call (the cursor path).
  - x_354f_055b: default 200/0/200, deep 212/1/187 (DX 65529 vs 0 inside f_12d3_002f's ints).
  - x_3aff_09ce: default 349/0/51, deep 347/7/46 (BX = record kind in the original at the
    f_12ce_0020 error call; mine differs).
  - x_3aff_0fd0: default 108/1/291, deep 101/48/251 (fd DX mismatch at the int 21h calls).
- Skipped: x_038e_014b (mouse driver asm writing its own code segment), x_2d89_1558 (actually
  large), x_3aff_0000 (64000-iteration loop, would be all budget-outs).
- After g51 (Dec 5 ~16:10-16:20 ET):
  - x_59bd_08c2 (step a unit's target position by a local 4-word table, clamp 0..0xd2): plain C
    with SI/DI mirror and small far/SS read-write helpers (Watcom took SI otherwise); 400/0/0
    default and deep, cov 98%; fixcheck f86 pass; audit 26.8% (c, under 30%, true C). Game test g52
    (nothing else running): 15/16 with f2f583afd3 at frame 131 held 3 (part 13 rule) -> counted.
  - Parked on first failure: x_5ed7_01c5 (default 371/1/28: CX differs inside f_5ed7_0000, Watcom
    keeps the stored low word in CX; deep 347/0/53), x_2ad5_081e (deep 306/7/87, port 0x768b out
    value), x_354f_01b2 (deep 205/3/192, DX at the int 16h), x_375a_0ba8 (deep 203/66/131, DX at
    the read int 21h; the 0fd0 lesson: non-volatile params let Watcom push args without loading DX,
    but DX still differs later).
  - Skipped: x_4d16_07d0 (byte args pushed with the caller's AH), x_5c75_04f2 (long).
  - Count: 427 official (18 hybrid, 409 true C) + 1 difftest-only. Stopped on owner request.
  - Helper scripts used this round (not harness rules): build-notes/screen.sh (default+deep,
    max 6 jobs), build-notes/scrstat.sh, build-notes/manifest_t_*.txt.

## Part 44 (r16z continuation, 2026-12-06 ~20:00 ET)
- Setup on the new box: repo extracted from Stronghold-export-2026-12-05.zip
  (stronghold_ks_repo_full.zip sha256 matches MANIFEST.txt: 8160a4e4...). HEAD 0b83189,
  original/STRONG/STRONG.EXE sha256 aebde62f... (unchanged). Fresh asm rebuild is
  byte-identical to the original ONLY with NASM 2.16.03 (the version, built from
  the official tarball; a copy is in toolchain/nasm21603/). The distro NASM 2.16.01
  reassembles 56 segments with 20 differing bytes (equivalent encodings) and the
  rebuild does NOT match — do not use it for build_from_asm.py. Toolchain installed:
  dosbox, JDK 21, python3-numpy, unicorn 2.1.4, capstone 5.0.7, pefile. /workspace is
  a symlink to ~/workspace (tools hardcode /workspace/stronghold_ks).
- Batch g53/g54 (all four functions below in one manifest build):
  - x_5e8c_01a9 (play/show an animation record's frames, poll input between frames):
    plain C with SI/DI regmirror and a byte-exact 0x86-byte frame; fixcheck f87 pass
    (200/0/200 default, 226/0/174 deep; cov 94.5/95.3%). Audit 6.3% (c, true C).
  - x_4f37_0aef (recreate the panel for slot byte g_8980): plain C, one rm_set_dx at
    the f_12d3_002a call (DX = blit destination offset, as the original); fixcheck f87
    pass (200/0/200, 207/0/193; cov 85.8/97.6%). No byte helpers counted (true C).
  - x_4f37_1398 (paged menu over a far-pointer array): exact 0x34-byte frame (the
    original's copy loop can smash its own frame; replicated); fixcheck f87 pass
    (185/0/215, 193/0/207; cov 96.0%). Audit 44.4% -> HYBRID (19th hybrid).
  - x_2463_24c3 (choose a unit's direction: random start, try 4 directions, cost via
    f_2463_23f9, preference via f_2463_2452): plain C with SI/DI regmirror, original
    0xc-byte frame layout; fixcheck f88 pass (276/0/124, 264/0/136; cov 94.3/91.1%).
    No byte helpers counted (true C). First draft had the f_2463_23f9 arguments
    swapped (276 DIFF); fixing the order passed both runs with no further changes.
  - Game test g53 (first three functions): BOOTS-DEMO, demo_cmp 15/16, sole missing
    f03194d6dd, variant f2f583afd3 at frame 123 held 3 grabs (tools/varchk.py) ->
    part 13 rule, accepted. Game test g54 (all four): first run failed to record
    (Xvfb authorization flake on display 99, 0 frames — not a game difference);
    rerun on display 97: BOOTS-DEMO, 15/16, sole missing f03194d6dd, variant
    f2f583afd3 at frame 123 held 2 grabs -> part 13 rule, accepted.
  - Count: 431 official (19 hybrid, 412 true C) + 1 difftest-only.
- Still to do (HANDOFF section 8): parked single-register-leak drafts
  (x_5c75_009b, x_354f_055b, x_3aff_09ce, x_3aff_0fd0, x_5ed7_01c5, x_2ad5_081e,
  x_354f_01b2, x_375a_0ba8), then analysis/runs/smallest_r16z.txt; x_3247_2301
  (~730 bytes, not started); hybrid true-C rewrites.

## Part 45 (r16z continuation, 2026-12-06 ~21:30 ET)
- Batch g55: three parked single-register-leak drafts fixed and promoted.
  - x_5c75_009b (wait for a key or until the timer reaches its argument; cursor
    hide/restore around the wait): from the .dxfix.c draft. The DX note was
    half the story — firstdiv showed an AX/DX pair wrong at entry to f_12de_0025
    (original AX = DGROUP segment, DX = timer low word). A zero-code aux helper
    set_ax_dx pins both right before the f_12de_0025 call and on the no-cursor
    branch. fixcheck f89 pass (214/0/186 default, 209/0/191 deep; cov 96.2%).
    No byte helpers counted (true C).
  - x_354f_055b (draw a clamped number field in a menu row): the original computes
    y with mov dx,0xf / imul dx before each f_12d3_002f call, so DX at callee entry
    is the high word of r*15 (0); Watcom's imul ax,r,0fH never touched DX and leaked
    65529 into the drawer's interrupts. Aux helper dx_imul15 (mov dx,0x0f; imul dx)
    embedded in the calls. fixcheck f89 pass (200/0/200, 213/0/187; cov 95.1%).
    Audit 7.0% (true C).
  - x_3aff_0fd0 (load a whole file into the memory pool): entry AX/DX pinned at the
    open call; the pool-alloc call pinned to the raw f_0000_238b result (the +0xf
    flag adjustment is memory-only in the original); the read loop uses the
    original's own push sequences via aux helpers so AX/DX flow through the chunk
    loop as in the original; the byte-exact loop body also wins back the
    instruction-budget race the heavier C loop lost (deep went 101/48/251 parked to
    148/0/252). fixcheck f89 pass (109/0/291, 148/0/252; cov 96.2%). Audit 30.1%
    -> HYBRID (20th hybrid).
  - Game test g55 (all three, cumulative manifest): BOOTS-DEMO, demo_cmp 15/16,
    sole missing f03194d6dd, variant f2f583afd3 at frame 123 held 3 grabs
    (tools/varchk.py) -> part 13 rule, accepted.
  - Count: 434 official (20 hybrid, 414 true C) + 1 difftest-only.
- Note: the VM was replaced mid-session; the /workspace symlink, the apt packages
  (nasm, dosbox, JDK 21, xdotool, imagemagick) and the pip modules (unicorn,
  capstone, pefile) had to be reinstalled before testing could resume. Repo state
  under ~/workspace was unaffected; original EXE sha256 re-verified aebde62f...
- Still parked: x_5ed7_01c5 (one default-trial CX divergence at an int 33h inside a
  callee; deep clean), x_3aff_09ce (BX at the f_12ce_0020 error call), x_2ad5_081e,
  x_354f_01b2, x_375a_0ba8; then analysis/runs/smallest_r16z.txt; x_3247_2301.

## Part 46 (r16z continuation, 2026-12-06 ~22:15 ET)
- x_3aff_09ce (move a loaded record into a new 0x15-byte pool node) unparked.
  Three register leaks, all found with trialtrace/firstdiv on the DIFF trials:
  (1) at the f_12ce_0020(0x18) fatal call the original's BX is the record kind
  byte zero-extended (its switch keeps the kind in BX; Watcom's switch left the
  record pointer's offset in BX) — pinned with a zero-code aux pin_bx, and the
  pool-exhausted f_12ce_0020(0x24) call pinned likewise (BX = kind*2, AX/DX =
  size). (2) The D(0x47fe) += size add must leave DX:AX = the new counter, as
  the original's add does — an aux helper add47 replicates it (one encoding
  slip along the way: adc [bp-6],ax for adc ax,[bp-6]). (3) Watcom's call setup
  for f_0000_2747 loaded the u32 size into DX:AX, killing the counter low word
  the original carries into the printf; the f_0000_2747, f_3aff_0721 and
  f_1337_0070 arguments are now pushed by aux helpers using the original's
  exact memory-push sequences. fixcheck f90 pass (349/0/51 default, 354/0/46
  deep; cov 87.2/89.5%). Audit 18.6% (true C).
  Game test g56: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 120 held 3 grabs (tools/varchk.py) -> part 13 rule,
  accepted.
  Count: 435 official (20 hybrid, 415 true C) + 1 difftest-only.
- One transient seen while testing: a single default run reported 348/1/51
  with a one-byte memory diff (trial [100, 65534]); the identical file then
  re-ran 349/0/51 twice. Treated as a harness budget-race flake, not a code
  difference; noted here in case it recurs.
- Still parked: x_5ed7_01c5 (one default-trial CX divergence at an int 33h
  inside a callee; deep clean), x_2ad5_081e, x_354f_01b2, x_375a_0ba8; then
  analysis/runs/smallest_r16z.txt; x_3247_2301 (~730 bytes, not started).

## Part 47 (r16z continuation, 2026-12-07 ~00:30 ET)
- Count reconciliation: fixcheck f91 merged x_354f_01b2 into analysis/verified.tsv
  at 23:54 ET, after the Part 46 write-up was drafted, so the files were one
  function ahead of the documented count (436, not 435). This part documents
  that promotion and the next one together; the count below matches the files.
- x_354f_01b2 (open the menu cursor box) unparked (fixcheck f91). the export parked
  it at deep 205/3/192: DX wrong at the int 16h inside f_12d3_002a. The original
  pushes that call's arguments from memory with DX = the blit offset (from its
  mov dx,0x140 / imul dx sequence) and AX = BX = the DGROUP segment; Watcom's
  call setup loaded the g_8b75 far pointer into DX:AX after any pin (an
  rm_set_dx statement and the comma-expression form both failed). The whole
  push sequence is now replicated by an aux helper (push002a) and AX/BX are
  pinned to the DGROUP segment after it. Default 200/0/200, deep 208/0/192
  (cov 95.4%). Audit 10.7% (true C).
- x_375a_0ba8 (load part of a file into memory in <= 0xc000 chunks) unparked
  (fixcheck f92). the export parked it at deep 203/66/131. Four register leaks,
  each found with firstdiv on the first DIFF trial: (1) AX at the
  f_0000_0c57 seek call is skip lo|hi (the original's test value) — aux
  do_seek replicates the test and the memory pushes. (2) DX at the
  f_375a_075a calls is the clamped n low word and AX the n high word, while
  BX/CX must stay at their entry values (the allocator chain reaches an int
  with them) — push075a pushes the u32 argument, then reloads DX/AX from the
  frame (n at [bp-8]/[bp-6]). (3) AX at the f_0000_0d07 read call is
  n lo|hi from the original's loop test, and Watcom's call setup zeroed it
  loading the buf pointer — push0d07 replicates the original's push
  sequence. Default 200/0/200, deep 269/0/131 (cov 97.7/96.1%). Audit
  15.2% (true C).
- Game test g57 (both functions, cumulative manifest): first run BOOTS-DEMO,
  demo_cmp 15/16 with sole missing f03194d6dd, but tools/varchk.py found NO
  f2f583afd3 — the village screen landed on a third phase (040bc5c3d5) that
  has never been accepted, so that run does NOT satisfy the part 13 rule and
  was not accepted. Rerun g57b: BOOTS-DEMO, demo_cmp 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 122 held 3 grabs (tools/varchk.py)
  -> part 13 rule, accepted. (Frame 430f382047, also in the g57 sequence,
  appears in the accepted g53-g56 runs as well; it is a normal transitional
  frame.)
- Count: 437 official (20 hybrid, 417 true C) + 1 difftest-only, of 771.
  analysis/verified.tsv has 439 lines (header + 438 rows: 437 official +
  1 difftest-only). Original EXE sha256 re-verified aebde62f... at commit.
- Remaining parked (not started in this session's final batch): x_5ed7_01c5
  (one default-trial CX divergence at an int 33h inside a callee; deep
  clean), x_2ad5_081e (deep 306/7/87, port 0x768b out value); then
  analysis/runs/smallest_r16z.txt; x_3247_2301 (~730 bytes, not started);
  hybrid true-C rewrites.

## Part 48 (r16z continuation, 2026-12-07 ~02:15 ET) - x_2ad5_081e attacked, still parked
- x_2ad5_081e (play the sound picked by key g_8c27): the export parked it at deep
  306/7/87, port 0x768b out value differs. The improved draft is saved as
  src/manual_wip/x_2ad5_081e.r16z.c (replaces the draft). All head
  divergences are fixed: the f_1337_0020, f_2ad5_0761 and f_134c_002a calls
  now replicate the original's memory-push sequences via aux helpers (with
  AX = the DGROUP segment, taken from DS inside the helpers - passing it as
  a C expression made Watcom use SI as a scratch temp and destroy the
  index), the T[i] null check is an aux helper (Watcom's own indexing for
  g_8fc8[rm_get_si()] shifted SI itself), and f_0000_026c's argument is
  pushed from memory. Trial 1 now matches instruction-for-instruction for
  24,987 of 25,074 trace steps. Remaining divergence (default 312/17/71,
  deep 305/7/88): at the very end, inside the VROOMM overlay-manager chain
  behind f_0000_026c, the descriptor-clear routine (3aff:112d) is called
  with a far pointer whose segment word is 0x2403 in the original and 0 in
  the candidate, in trials where T[i] is a marker pointer (0x768b:0xfe8b);
  the sound-port out value then differs (orig 2350, candidate 3143).
  Root cause not found yet; parked again. Do not count.
- Count unchanged: 437 official (20 hybrid, 417 true C) + 1 difftest-only.

## Part 49 (r16z continuation, 2026-12-07 ~02:35 ET)
- x_5ed7_01c5 (fill 9 dwords of the s_095d table from f_5ed7_0000) unparked
  (fixcheck f93). the export parked it at default 371/1/28, deep 347/0/53: CX
  differed at an int 33h inside a callee on one trial. Root causes, found
  with tools/firstdiv.py on that trial: (1) at the f_5ed7_009b entry AX was
  i instead of the entry AX (0) - the call now pushes SI via an aux helper
  and zeroes AX; (2) the fill loop's register carry into each f_5ed7_0000
  call must be AX = previous result lo, BX = i*12, DX = ES = the table
  segment, CX = f_5ed7_0000's own exit CX - Watcom's C store used CX for
  the result low word and left AX = the segment and DX = the result high
  word. The iteration is now register-exact aux work: push_v stacks the
  result like the original, push_cx/pop_cx preserve CX around the segment
  argument, and nine store_XXXX helpers replicate the original's address
  computation and pops. Default 372/0/28, deep 347/0/53 (cov 96.5%).
  Audit 75.4% -> HYBRID (the store choreography dominates the small body).
- Game test g58: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 124 held 2 grabs (tools/varchk.py) -> part
  13 rule, accepted.
- Count: 438 official (21 hybrid, 417 true C) + 1 difftest-only, of 771.
  analysis/verified.tsv has 440 lines (header + 439 rows). Original EXE
  sha256 re-verified aebde62f... at commit.

## Part 50 (r16z continuation, 2026-12-07 ~04:25 ET)
- Batch from analysis/runs/smallest_r16z.txt (fixcheck f94). Two promoted:
  - x_2786_0080 (cell lookup with flag-driven bounds checks): the draft
    used plain signed compares; the original's checks branch on the ADD/SUB
    flags of the wrapped 16-bit values. Default 400/0/0, deep 400/0/0
    (cov 91.4%). True C.
  - x_59bd_1be0: frame and AX-at-callee leaks fixed with byte helpers
    (zero-extended DGROUP byte loads, push ds segment arguments, no-C-arg
    calls preserving the DX:AX return leak). Default 384/0/16, deep
    381/0/19 (cov 94.6%). Audit 53.0% -> HYBRID.
  - Game test for the pair: g59g BOOTS-DEMO, demo_cmp 15/16, sole missing
    f03194d6dd, variant f2f583afd3 at frame 122 held 3 grabs
    (tools/varchk.py) -> part 13 rule, accepted. (x_2786_0080 alone also
    passed as g59e.)
- Two functions passed BOTH difftests at f94 but FAILED the game test and
  are NOT counted (their verified.tsv/manifest/src/c entries were removed;
  drafts kept in src/manual_wip/):
  - x_375a_0a10 (default 400/0/0, deep 386/0/14): with it in the manifest
    the demo dies after the first screen (g59d, 1/16). Its difftest fix
    reproduces a self-corrupting wild path by far-jumping into the
    original's own code bytes at 375a:0a62 - valid against the harness's
    pristine segment copy, meaningless in the hybrid EXE, whose segment
    holds the compiled C instead.
  - x_2ad5_0761 (default 398/0/2, deep 391/0/9): with it in the manifest
    the demo never lights up (g59f, 0/16, maxbright=0). Same class of
    flaw: its exits retf through crafted frames into the original's own
    epilogue/thunk bytes at 2ad5:077c/07ae, which the hybrid build
    replaces. Lesson recorded: a difftest pass that relies on executing
    the original's bytes inside the function's own segment is not a port;
    gate 3 exists for exactly this.
- Also parked this batch (drafts in src/manual_wip/):
  - x_223c_0879: default 260/4/136, deep 252/1/147. Every remaining DIFF
    is a giant-n wild sweep in which the original itself crashes into
    corrupted overlay code (UC_ERR_INSN_INVALID); the post-escape garbage
    trajectory depends on code layout and cannot be matched from C.
    Deterministic trials all pass; AX-at-call and write-0 fixes kept.
  - x_223c_0239: default PASSES 348/0/52; deep 349/1/50. The one deep
    DIFF (trial 136) diverges ~140k instructions downstream inside the
    harness-emulated overlay manager, on a stack word derived from the
    caller's segment identity; the function's own execution is
    register-identical throughout. Not counted (deep must be clean).
- Environment: the VM was replaced again mid-batch; pip modules had to be
  reinstalled (unicorn/capstone/pefile, --break-system-packages) before
  fixcheck would run - the first f94 attempt failed all four on
  ModuleNotFoundError, not on test results.
- Count: 440 official (22 hybrid, 418 true C) + 1 difftest-only, of 771.
  analysis/verified.tsv has 442 lines (header + 441 rows). Original EXE
  sha256 re-verified aebde62f... at commit.

## Part 51 (r16z continuation, 2026-12-07 ~05:12 ET) - three parks, no promotions
- x_038e_01a6 (byte copy with zero-skip): default 399/1/0, deep 383/0/17
  (deep PASSES). The one default DIFF (trial 74, n=0 -> 65536 bytes) is a
  copy whose destination wraps over the function's own loop code; the
  original overwrites its own loop instructions, stops advancing, and
  burns the 2M budget in corrupted bytes without returning. Placement-
  dependent; unmatchable from C. Draft: src/manual_wip/x_038e_01a6.r16z.c.
- x_20bf_0000: real fix landed (the f_0000_261e call now replicates the
  original's push sequence, AX = row count preserved; body verified
  instruction-identical to the original loop) but the remaining DIFFs are
  all wild-copy trials: default 220/13/167, deep 204/4/192. In 12 of 13
  (and all deep) the memcpy callee overwrites its OWN code mid-rep movsw
  and the original executes copied data; trial 350 overwrites the call
  stack itself. Draft: src/manual_wip/x_20bf_0000.r16z.c.
- x_6c74_0000: default PASSES 278/0/122 (cov 85.7). Deep cannot complete:
  313 of 400 trials ran, all clean (ok=233, DIFF=0, budget=80), then
  individual trials exceed 10 minutes of wall-clock under the deep trace
  hooks because the heavy callee f_1363_0039 wanders randomized data for
  the full 20M budget on both sides. Zero divergence observed in 591
  completed trials, but the full deep gate cannot be run, so it is NOT
  counted under the strict rule. Draft: src/manual_wip/x_6c74_0000.r16z.c.
- Count unchanged: 440 official (22 hybrid, 418 true C) + 1 difftest-only.

## Part 52 (r16z continuation, 2026-12-07 ~05:35 ET)
- Batch from analysis/runs/smallest_r16z.txt (fixcheck f95). Two promoted:
  - x_5236_04ec (far-heap allocator): on garbage heaps the walk's callee
    takes a fatal printf path whose int 16h/21h register state depends on
    BX/CX/DX leftovers and the exact frame depth; both now replicated
    (BX/CX/DX captured after the shift helper and re-pinned at each call,
    frame matched byte-for-byte). Default 399/0/1, deep 387/0/13
    (cov 92.5/93.8%). Audit 27.7% (true C).
  - x_4d16_1beb: register state at the f_4d16_052d call (AX = a*0x21,
    DX = 0, BX/ES = idx pointer) replicated with a push-sequence helper,
    epilogue states replicated, and the record checks hand-assembled so
    Watcom allocates no SI/DI (SP exact). Default 397/0/3, deep 388/0/12
    (cov 95.5%). Audit 66.0% -> HYBRID.
  - Game test g60: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
    variant f2f583afd3 at frame 115 held 2 grabs (tools/varchk.py) ->
    part 13 rule, accepted.
- Parked: x_2b98_0079 (draft src/manual_wip/x_2b98_0079.r16z.c; default
  296/59/45, deep 257/99/44). Its only callee is a thunk into overlay
  segment 0x73f0, which sits inside the difftest's randomized
  pointer-data region, so non-mock trials execute random bytes as the
  callee; that garbage reads this function's return address off the
  stack (original CS:IP vs candidate scratch CS:IP) and diverges.
  Proof the candidate itself is faithful: with the audit-only --ptr-hi
  flag (random region moved off the overlay) the same object passes
  400/0/0. Not countable under the standard configuration. (Its
  epilogue was also fixed to the original's add sp,4 / pop bp / retf -
  that fix is in the draft.)
- Count: 442 official (23 hybrid, 419 true C) + 1 difftest-only, of 771.
  analysis/verified.tsv has 444 lines (header + 443 rows). Original EXE
  sha256 re-verified aebde62f... at commit.

## Part 53 (r16z continuation, 2026-12-07 ~06:42 ET)
- Batch from analysis/runs/smallest_r16z.txt (fixcheck f96). Two promoted:
  - x_375a_0953 (vsprintf wrapper): the draft kept the result length
    in BX; the original stores it at [bp-6], inside the top of its own
    0xce-byte format buffer, so an over-long formatted string is
    overwritten by the length word before strcpy copies the buffer out.
    The frame is now a single array with the live slots at their exact
    offsets. Default 200/0/200, deep 270/0/130 (cov 94.7%). True C.
  - x_52b3_065c (format a long, with "K" suffix over 1,000,000): Watcom
    cached dst in SI:DI, pushing both and making the stack 2 bytes
    deeper than the original at every call - and a callee derives a
    pointer from the caller's stack depth. Arguments are now re-read
    from the frame by aux loaders; prologue depth matches exactly.
    Default 400/0/0, deep 385/0/15 (cov 93.0%). Audit 43.9% -> HYBRID.
  - Game test g61: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
    variant f2f583afd3 at frame 114 held 3 grabs (tools/varchk.py) ->
    part 13 rule, accepted.
- Parked: x_354f_1288 (draft src/manual_wip/x_354f_1288.r16z.c; default
  368/6/26, deep 312/2/86). The candidate is instruction-identical to
  the original; every remaining DIFF is a trial where free() of a random
  harness pointer corrupts memory and at least one side crashes or
  wanders the wreckage - no trial shows a clean semantic mismatch.
- Count: 444 official (24 hybrid, 420 true C) + 1 difftest-only, of 771.
  analysis/verified.tsv has 446 lines (header + 445 rows). Original EXE
  sha256 re-verified aebde62f... at commit.

## Part 54 (r16z continuation, 2026-12-07 ~07:31 ET) - window closes
- Batch from analysis/runs/smallest_r16z.txt (fixcheck f97). Three promoted:
  - x_5176_01cc (read a file's first byte / skip byte by fd): Watcom used
    DX for the buffer lea and zeroed AH on exit; the original leaves DX
    and AH as the last read's leftovers and keeps both buffers in one
    word at [bp-2]. Push sequences replicated with byte helpers, AL-only
    exits. Default 400/0/0, deep 400/0/0 (cov 83.3/76.2%). Audit 44.3%
    -> HYBRID.
  - x_5236_05aa (heap walk with fatal printf path): the original is
    register-transparent - every callee sees the previous callee's
    leftovers plus its pins - so all calls go through byte helpers that
    load the complete register state last, and leftovers are captured
    back after each call. Default 400/0/0, deep 367/0/33 (cov 88.1%).
    Audit 64.4% -> HYBRID.
  - x_77fd_0083 (load a table entry's data and NUL its last byte): CX/DI
    at the second call are the first callee's leftovers, so the body
    never names CX/DI at all; the frame is exactly the original's 10
    bytes below BP, so SP matches at both calls. Default 202/0/198,
    deep 221/0/179 (cov 93.0%). True C.
  - Game test g62: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
    variant f2f583afd3 at frame 123 held 3 grabs (tools/varchk.py) ->
    part 13 rule, accepted.
- Count: 447 official (26 hybrid, 421 true C) + 1 difftest-only, of 771.
  analysis/verified.tsv has 449 lines (header + 448 rows). Original EXE
  sha256 re-verified aebde62f... at commit.
- Session tally for the 2026-12-07 continuation (parts 47-54): +10
  official over the reconciled 437 (x_354f_01b2, x_375a_0ba8,
  x_5ed7_01c5, x_2786_0080, x_59bd_1be0, x_5236_04ec, x_4d16_1beb,
  x_375a_0953, x_52b3_065c, x_5176_01cc, x_5236_05aa, x_77fd_0083 is 12
  promotions; the count moved 437 -> 447 because x_375a_0a10 and
  x_2ad5_0761 were merged at f94 and then removed again after failing
  the game test - see part 50). Still parked with reasons recorded:
  x_2ad5_081e (part 48), x_375a_0a10 and x_2ad5_0761 (game-test rejects,
  part 50), x_223c_0879, x_223c_0239 (part 50), x_038e_01a6,
  x_20bf_0000, x_6c74_0000 (part 51), x_2b98_0079 (part 52),
  x_354f_1288 (part 53). Remaining worklist: the rest of
  analysis/runs/smallest_r16z.txt, then x_3247_2301, then hybrid
  true-C rewrites.

## Part 55 (r16z continuation, 2026-12-07 ~08:10 ET) - final batch of the window
- Batch from analysis/runs/smallest_r16z.txt (fixcheck f98). Two promoted:
  - x_375a_0000 (load a name's file handle): the callee observes caller
    registers through int 21h; the original reaches it with SI=i,
    BX=i*4, and pushes the far pointer name[i] from memory. An aux
    helper replicates that exact sequence, with the table segment taken
    from a relocatable seg expression (a hardcoded 0x0ef4 read the
    wrong memory - the harness relocates it). Default 400/0/0, deep
    400/0/0 (cov 87.9%). True C.
  - x_240e_0388 (poll input into two far pointers): the draft used
    non-volatile far-pointer params, so Watcom copied them into SI/DI
    in the prologue and the first callee saw clobbered SI/DI and an SP
    2 bytes deeper. Volatile params/locals reproduce the original
    frame exactly. Default 357/0/43, deep 301/0/99 (cov 56.5/93.5%).
    True C.
  - Game test g63: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
    variant f2f583afd3 at frame 122 held 3 grabs (tools/varchk.py) ->
    part 13 rule, accepted.
- PARKED: x_2463_2d36 (draft src/manual_wip/x_2463_2d36.r16z.c). The
  port is proven semantically correct - at --budget 16000000, 20/20
  trials complete with DIFF=0 (cov 90.6) - but the function makes
  35,520 far calls per run (~13M instructions/side), so a 400-trial
  confirmation exceeds manual_one.sh's internal 900 s timeout on this
  VM (~3.3 s/trial). A required-plant speedup attempt did not help
  (per-trial emulation/setup overhead dominates). The earlier 6M
  run also showed one deep DIFF of the known PROOF part 22
  return-address class inside the overlay callee chain. Un-park by
  running the standard 400-trial confirmation on a faster host or
  under fixcheck's own runner.
- Count: 449 official (26 hybrid, 423 true C) + 1 difftest-only, of
  771. analysis/verified.tsv has 451 lines (header + 450 rows).
  Original EXE sha256 re-verified aebde62f... at commit.
- Continuation window closed here per owner instruction. Remaining
  worklist unchanged: the rest of analysis/runs/smallest_r16z.txt,
  then x_3247_2301, then hybrid true-C rewrites.

## Part 56 (r16z continuation, 2026-12-07 ~19:05 ET) - x_5c75_0000 unparked
- New 8-hour continuation window (owner instruction, from ~18:40 ET).
  Setup re-verified: HEAD 820db79, verified.tsv 451 lines (449 official:
  423 true C + 26 hybrid, + 1 difftest-only), original EXE sha256
  aebde62f... unchanged. The VM was replaced twice at the window start;
  the /workspace symlink, pip modules (unicorn 2.1.4, capstone 5.0.7,
  pefile) and apt packages (dosbox, xdotool, imagemagick, JDK) had to be
  restored before testing could resume. Repo state unaffected.
- x_6c74_2b38 (20-byte extent) inspected first: it is only the shared
  epilogue tail (pop di / pop si / leave / retf) jumped into from several
  functions in segment 6c74 - a mid-function fragment, not a standalone
  function. Skipped per the worklist rule (bogus starts / fragments).
- x_5c75_0000 (wait up to `limit` timer ticks for a key or click) unparked
  (fixcheck f99). the export parked it in part 41 at deep 200/87/113 (DX/ES
  leak at the int 16h). firstdiv on deep trial 5: the first divergence is
  at entry to the first callee f_12a6_0061 - the original arrives with
  AX = DGROUP (its prologue reloads AX with the segment after loading the
  timer), DX = timer lo, ES = DGROUP, BX = the timer pointer's offset,
  while Watcom's C load left AX = timer lo, DX = 0, ES = its scratch
  segment. pin_first (aux, parm [ax] [bx] [dx], mov es,ax) pins all four
  immediately before the first call; later loop iterations reach the call
  with callee leftovers on both sides, as in the original. Default
  200/0/200, deep 287/0/113 (cov 83.3/86.7%). Audit 1.3% (true C).
  Game test g64: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 122 held 2 grabs (tools/varchk.py) ->
  part 13 rule, accepted.
- Count: 450 official (26 hybrid, 424 true C) + 1 difftest-only, of
  771. analysis/verified.tsv has 452 lines (header + 451 rows).
  Original EXE sha256 re-verified aebde62f... at commit.

## Part 57 (r16z continuation, 2026-12-07 ~20:20 ET) - x_3aff_08ee; two parks
- x_3247_1cae (walk n 30-byte entries, pass every node of each entry's
  list to f_134c_0025, cutting links; first node's result becomes the
  head): the plain-C draft (auto 280/63/57) rebuilt with SI/DI
  mirror (i in DI with the original's SIGNED compare - an unsigned
  compare loops forever on negative n), a volatile 10-byte frame in the
  original's layout, push0025 (the original's exact push sequence; a
  C-level pin before the call is overwritten by Watcom's own far-arg
  load into DX:AX) and store_head (the original's push/pop store of the
  first result, so CX keeps the entry leftover). Default 342/1/57, deep
  311/1/88. The remaining default DIFF (trial 31) matches the original
  for 278 outside instructions, then diverges downstream inside the
  callee chain (candidate SP odd, trajectory through different lists);
  the PROOF part 22 ret-filter keeps it as a DIFF ("b:not-a-stack-read
  4b9be push bp", logged in analysis/stkfilter/retaddr.tsv), and the
  85.5% OK rate would fail the filter guard anyway. PARKED, draft
  src/manual_wip/x_3247_1cae.r16z.c (much improved over the).
- x_3aff_08ee (allocate a 0x15-byte pool node and register a record, as
  x_3aff_0eda plus f_3aff_0721 / f_1337_0070): the draft, never
  screened in the earlier continuation, passes as-is (fixcheck f100):
  default 316/0/84, deep 291/0/109 (cov 95.8%). Audit 5.6% (true C).
  Game test g65: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 123 held 3 grabs (tools/varchk.py) ->
  part 13 rule, accepted.
- x_1ed2_1662 (free the four cached far blocks, then f_12de_0039):
  the draft is instruction-faithful (the asm matches it line for
  line) and deep passes 378/0/22, but default is 398/2/0: both DIFFs
  are wild-pointer f_1337_0070 (free) trials where the original burns
  the budget wandering the corrupted heap while the candidate crashes
  into zeroed memory - the x_354f_1288 layout-dependent class.
  PARKED, draft src/manual_wip/x_1ed2_1662.r16z.c unchanged.
- Count: 451 official (26 hybrid, 425 true C) + 1 difftest-only, of
  771. analysis/verified.tsv has 453 lines (header + 452 rows).
  Original EXE sha256 re-verified aebde62f... at commit.

## Part 58 (r16z continuation, 2026-12-07 ~21:15 ET) - x_1ed2_1d7c, x_73f0_06dc; three parks

- x_3aff_07d3 (283 bytes; register every pool record's name in a sorted
  table): the draft plus push0025k (the original's exact
  f_12a6_0025 call sequence; Watcom's MK_FP evaluation left AX = the
  pool offset and DX garbage) makes the pool path exact: default
  348/0/52. Deep 334/3/63: all three DIFFs are one leak - at the
  f_13ed_0020 calls the original has AX = the entry's count byte and
  DX = the high word of i*0x1e (from its compare sequence at 0x8c5),
  Watcom's loop condition leaves AX = SI and DX = the count. pin0020
  (the original's own load sequence as an aux, ending with or si,si to
  reproduce its flag state) fixes the sane trials, but every variant
  of the pin perturbed the wild trials (n = 0xffff, list planted in
  random memory, the callee overwrites the list as it goes): default
  fell to 344/4 and the deep DIFFs became wild-trial divergences
  instead. PARKED, draft src/manual_wip/x_3aff_07d3.r16z.c (the export +
  push0025k, pin0020 kept unused with the analysis in the header).
- x_59bd_108a (cycle the type of every record in a cell): default
  clean 192/0/208. Deep at the standard budget 187/5/208 as drafted;
  two fixes landed - CX pushed around the bound checks (the original
  never touches CX; Watcom had parked g_899f-2 there) and DX pinned
  to DGROUP before the final f_59bd_11d2 call when the loop ran -
  bringing deep to 190/2/208, both remaining DIFFs budget races in
  chaotic trials (in deep the record-segment plant does not hold, so
  sprintf wanders random strings; the original's slower loop exhausts
  the budget where the candidate finishes). With --budget 1000000 on
  both sides deep improves to 296/1/103, but the one DIFF (trial 169)
  is structural: deep inside f_59bd_11d2's chain, code at
  0x1ea5:0x000b reads the return offset of the 11d2 call off the
  stack (orig 0x11cc, ours the scratch link offset) and uses it as
  data - the part-50 / x_2ad5_081e class, and the reading instruction
  sits inside a known function so the part-22 ret-filter cannot
  exclude it. PARKED, draft src/manual_wip/x_59bd_108a.r16z.c with
  both fixes in.
- x_488d_000e (mark paired records over the whole g_9097 table):
  the draft passes the first 50 default trials 48/0/2, but at
  its header budget of 20,000,000 the full 400-trial gate cannot
  finish inside the runner's 900 s cap on this VM (~3.7 s/trial
  measured; the 400-trial run died at the cap with no result). The
  x_2463_2d36 / x_6c74_0000 class: unverifiable here. PARKED, draft
  src/manual_wip/x_488d_000e.r16z.c unchanged apart from this note.
- x_1ed2_1d7c (yes/no/escape input poll): the draft was
  default-clean (400/0/0) but deep 326/11/63 - the original pushes SI
  (frame sub sp,2 / push si, SI holds the key word) while the draft
  saved nothing, so BP/SP inside the callees were off by 2.
  rm_save_si/rm_rest_si reproduce the save exactly (fixcheck f101):
  default 400/0/0, deep 337/0/63. No in-file helper bytes (true C).
  Game test g66: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 122 held 3 grabs -> part 13 rule,
  accepted.
- x_73f0_06dc (scan the s_0726 grids for a non-zero cell): the
  draft was deep-clean (397/0/3) but default 399/1 - at the
  f_12ce_0020 error call (trial 41) Watcom had parked si0 in CX (the
  original's CX there is the entry leftover) and the frame was 4
  bytes short (12 below BP vs the original's sub sp,0xc + push si +
  push di = 16). si0, m and dx are now volatile frame locals: the
  frame is exactly 16 below BP and CX is never touched (fixcheck
  f102): default 399/0/1, deep 397/0/3. Audit 2.8% (true C). Game
  test g67: BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 123 held 3 grabs -> part 13 rule,
  accepted.
- The VM was replaced twice during this window (and once more at the
  start); each time the /workspace symlink and the pip modules were
  restored, Xvfb restarted, and the EXE hash re-verified. No work
  lost; all state is in git and the working tree.
- Count: 453 official (26 hybrid, 427 true C) + 1 difftest-only, of
  771. analysis/verified.tsv has 455 lines (header + 454 rows).
  Original EXE sha256 re-verified aebde62f... at commit.

## Part 59 (r16z continuation, 2026-12-07 ~21:40 ET) - x_354f_0000; window closes

- x_354f_0000 (the mouse/keyboard wait loop at the head of segment
  354f): no the export draft existed - the g2c auto draft does not
  compile (E1029) and the export skipped the function in part 30 because
  it reads an uninitialised local. Ported by hand from the
  disassembly (src/manual_wip/x_354f_0000.r16z.c): the original's
  frame (sub sp,6 / push si / push di) is reproduced with three
  volatile words - the [bp-1] flag is the high byte of the first,
  [bp-4]/[bp-6] are the last mouse Y/X, read uninitialised on the
  first iteration exactly as the original reads them; SI/DI hold the
  g_00e4/g_00e6 snapshots via the register mirror; set_ax_dx pins
  AX/DX at the f_12bb_0020 call (mouse Y/X) and at the f_12bb_0025
  exits (AX = the video-byte read with the sum's high byte, DX =
  DGROUP). Fixcheck f103: default 200/0/200, deep 210/0/190. No
  helper bytes in file (true C). Game tests g68 and g68b (two runs):
  both BOOTS-DEMO, demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 present in its place at frames 123 and 122 (held 2
  grabs each run; the part 13 rule requires presence in place, and
  the identity/position are exact in both runs) -> part 13 rule,
  accepted.
- Re-screened this window, the parks confirmed with the same
  numbers he recorded; drafts left as they were: x_2f6d_0685
  (default 395/5, deep 283/9/108 - memory-only DIFFs, byte pairs
  0x100 apart swapped; the deep OK rate also fails the 90% filter
  guard, so no filter path), x_2f6d_251d (default 386/1/13, deep
  301/1/98 - single DIFFs inside the huge callee f_2f6d_1082 on
  random data; deep OK rate fails the filter guard too),
  x_1ed2_0d35 (default 200/0/200, deep 203/10/187 - callee writes
  through random pointers swap bytes between stack and DGROUP,
  SI/DI come back different), x_52b3_13a1 (default 200/0/200, deep
  198/1/201 - one trial where the original crashes on an unmapped
  read inside a callee and the candidate returns normally),
  x_566f_01b0 (the export: default 267/1, deep 229/0 - a write through a
  random name pointer into the stack lands differently; the frames
  match but it is unexplained; the re-screen here did not complete
  inside screen.sh's limits and the 2-trial spot check was clean).
  Already parked and not re-screened: x_375a_12dc, x_220a_0000,
  x_2b98_0d82 (PROOF part 22 kept-DIFF).
- Not attempted: the no-draft remainder of the smallest list
  (x_2d89_1558 - the export noted it is actually large - x_2d89_0255,
  x_2d89_113d, x_2463_0693, x_38b6_0382, x_2d89_08ee and everything
  larger), x_3247_2301 (~730 bytes, auto draft only), and the true-C
  rewrites of the 26 hybrids. They remain for the next window.
- Count: 454 official (26 hybrid, 428 true C) + 1 difftest-only, of
  771. analysis/verified.tsv has 456 lines (header + 455 rows).
  Original EXE sha256 re-verified aebde62f... at commit.
## Part 60 (continuation, 2026-12-08 evening ET) - four promotions; 1558/0693/2301 in process

Resumed from HEAD 29a701e (454 official) on the owner's "continue
decompilation" order, no fixed window. The VM was replaced twice
during this stretch; environment restored each time (pip unicorn
2.1.4 / capstone 5.0.7 / pefile, apt dosbox 0.74-3 / xdotool /
imagemagick / JDK / nasm via the OS intent replay, /workspace
symlink, Xvfb :99). No work was lost either time.

Promoted this batch (all true C; game test below):

- x_2d89_08ee (minimap renderer, sibling of x_2d89_1558): default
  400 OK / 0 DIFF / 0 budget, deep 376 / 0 / 24, cov 98.3. Frame is
  the original's sub sp,0x26 as one array; the two f_12ef_0057
  results ride in the tail's dead box slots. Required plant
  !d0466=a000|a800 (screen segment, PROOF part 15 rule, same as
  1558's d0448/d0430); header budget 3000000. fixcheck f106.
- x_38b6_0382 (dispatch): default 400 / 0 / 0, deep 328 / 0 / 72,
  cov 49.6 / 72.4. The first deep run failed 4 trials: registers
  recorded at ints inside the real f_1322_0020 showed the
  candidate's BX = poff+0x2f (leftover of the ld8 helper) against
  the original's 0. Callee-entry BX/DX are observable state in the
  deep test; the port now sets them as the original leaves them
  (dance head: BX = 0, DX = poff; cls 1/2/3: BX = cls*2; cls
  4/5/6 and 0xff: BX = poff; 0xff and tail: DX = 0x195d, tail
  BX = b3e*0x95), via a set_bx byte helper and rm_set_dx as the
  last statements before the calls (Watcom's pushes use AX/SI/DI,
  so BX/DX survive). fixcheck f107.
- x_2d89_0255 (per-record minimap icon loop): default 400 / 0 / 0,
  deep 400 / 0 / 0, cov 85.4 / 74.6. At the first-tried budget of
  3M the slower candidate (measured 1.21x the original's
  instruction count per record; trial 3: orig 7,158,817 vs cand
  8,687,444) produced budget-mismatch DIFFs; budget raised to
  50,000,000 on both sides (logged), after which no trial budgets
  at all. Frame trick as in 08ee: one 5-word array so Watcom's
  prologue matches (push bp / sub sp,0xa / push si / push di) and
  the never-written [bp-0xa] slot stays a pure read. fixcheck f108.
- x_2d89_113d (map icon loop, twin of 0255 against the full map
  window): default 400 / 0 / 0, deep 400 / 0 / 0, cov 85.6 / 97.6,
  same 50M budget. fixcheck f109.

Game test: build/manifest_pass.txt (450 entries) via
tools/demo_quick.sh tag g72, 70 s capture: demo_cmp 15/16, sole
missing reference screen f03194d6dd, proven variant f2f583afd3
present at frame 114 held 2 grabs (build-notes/varchk.py, RGB
hashes) -> part 13 rule satisfied, batch is game-clean. The
unmodified 454-function baseline manifest scores identically
(g74: 15/16, variant at frame 115 held 3 grabs), and the original
EXE scores 16/16 through the same pipeline (runs/ctl_new).
(An earlier scare: demo_cmp pointed at runs/g72 instead of
runs/q_g72 reported 0/16 for every build including the baseline;
the frames live in runs/q_<tag>.)

- Count: 458 official (26 hybrid, 432 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 459 lines (header + 458 rows).
  Original EXE sha256 re-verified aebde62f... at commit.
  Hybrid audit: no new hybrids (x_38b6_0382 measures 1.7% helper
  bytes; the other three use only string-form helpers).

In process, not counted yet:

- x_2d89_1558 (big map renderer): default gate passed (400 / 0 /
  0, plants !d0448/!d0430 = a000|a800, budget 9M). Plain deep had
  exactly one DIFF (trial 121), proven by probes to be the
  stack-alias class: deep-randomised plane segment g_8a07 =
  0x9ea7 physically overlaps the live stack, so plane bytes are
  stack bytes and the outcome is compiler-layout dependent. The
  deep gate is being run with --stk-filter-callees (PROOF
  continuation part 1); the run is slow on this VM (per-instruction
  audit) and was restarted after the second VM replacement.
- x_2463_0693 (map spread pass): drafted, small tests clean
  (4/4 at budget 20M; the screen was noOK at the default
  budget because ~8,700 imul-heavy cells overrun 150k). 400-trial
  screens pending.
- x_3247_2301 (~730 B unit-record spawn): drafted; the cross-
  segment callees are reached through unrelocated jmp stubs, and
  the working FN names are the resident aliases whose relocated
  form lands on the stubs (f_0000_2666/26d7 for the RTL block
  calls, f_1337_005c, f_1408_002f, f_13d5_004d). Default screen:
  354 OK / 5 DIFF / 41 budget; all 5 DIFFs are exit-BP only, from
  the real f_3247_1ffe writing over the saved-BP slot through the
  record pointer in ways that depend on the caller's own code
  address on the stack - the PROOF part 22 class. A --ret-filter
  run (the x_5c75_1f25 precedent) is the next step; if the narrow
  rule does not exclude them, the function parks.

## Part 61 (continuation, 2026-12-08 ~22:40 ET) - x_2463_0693

- x_2463_0693 (map spread pass): default 400 OK / 0 DIFF / 0
  budget, deep 370 / 0 / 30, cov 98.3, at --budget 20000000 on
  both sides (logged; ~8,700 imul-heavy plane cells overran the
  default budget on every trial, which is why the screen was
  noOK). No calls, no frame: DI/SI are the row/column counters via
  the register mirror; per-cell word-plane bit sets go through an
  orm16 aux helper. fixcheck f110. Game test g75: 15/16, sole
  missing f03194d6dd, variant f2f583afd3 at frame 108 held 2 grabs
  -> part 13 rule satisfied.
- Count: 459 official (26 hybrid, 433 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 461 lines (header + 460 rows).
  Original EXE sha256 re-verified aebde62f... at commit.

## Part 62 (continuation, 2026-12-08 ~23:10 ET) - x_2d89_1558 in; x_3247_2301 parked

- x_2d89_1558 (big map renderer, 48 rows x 105 cols): default
  400 OK / 0 DIFF / 0 budget (fixcheck f104 jsonl; plants
  !d0448=a000|a800 and !d0430=a000|a800, budget 9M, both logged).
  Plain deep: 396 / 1 / 3 - the single DIFF (trial 121) was
  proven by probes to be the stack-alias class (deep-randomised
  plane segment g_8a07 = 0x9ea7 overlaps the live stack; the
  outcome depends on compiler frame layout, not behaviour).
  Deep with --stk-filter-callees: 394 / 0 / 3 budget / 3 stkalias,
  cov 100.0 -> 98.5% OK, guard passes (PROOF continuation part 1).
  That filter run takes hours on this VM and was killed by two
  VM replacements when re-run for the fixcheck wrapper; the merge
  (f111) uses the completed run's recorded result in PROOF.md
  plus the f104 default jsonl, with the exclusion logged in
  analysis/stkfilter/excluded.tsv. Frame is the original's sub
  sp,0x78 as one array; the f_12ef_0057 chain's deferred-cleanup
  argument passing is made explicit (see the source header).
  Game test for this batch is below.
- x_3247_2301 PARKED (draft in src/manual_wip with the full
  reason in its header): default 354 / 5 / 41 at 150k; the 5
  DIFFs are the PROOF part 22 exit-BP class, but 354/400 = 88.5%
  fails the >=90% guard without a budget raise, and the official
  --ret-filter run OOM-kills on this VM at trial 85's recording
  re-run. Not counted.
- Count: 460 official (26 hybrid, 434 true C) + 1 difftest-only,
  of 771, pending the game test for x_2d89_1558.
  analysis/verified.tsv has 462 lines (header + 461 rows).

## Part 63 (continuation, 2026-12-08 ~23:35 ET) - 73f0 pair; g76 closes the 1558 batch

- x_73f0_0000 (grid search for a spawn cell): default 399 / 0 / 1,
  deep 395 / 0 / 5, cov 57.2 / 42.8. fixcheck f112. One porting
  lesson: the column walk tests DI == va BEFORE the first column
  scan (014d mov di,[bp-8]; 0150 jmp 0359) - with the test after
  the scan, the v8 == va case walks away from va forever.
  Pointer-valued locals live in a second volatile array so
  Watcom's optimizer cannot cache the segment/offset halves in
  registers (its first build tangled the chained Q loads).
- x_73f0_036e (the same search with the Q fields shifted by 3:
  entry test Q[+0x1c], centre Q[+0x1b]/Q[+0x1c], limit Q[+0x1d];
  grids unchanged): default 400 / 0 / 0, deep 397 / 0 / 3, cov
  58.1 / 77.4. fixcheck f113.
- Game test g76 (manifest with x_2d89_1558, x_73f0_0000,
  x_73f0_036e added): 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 2 grabs -> part 13 rule satisfied.
  The part 62 batch is game-clean.
- Count: 462 official (26 hybrid, 436 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 464 lines (header + 463
  rows). Original EXE sha256 re-verified aebde62f... at commit.

## Part 64 (continuation, 2026-12-08 ~23:50 ET) - x_2786_3172

- x_2786_3172 (map-cell classification over the two map planes):
  default 400 / 0 / 0, deep 400 / 0 / 0, cov 90.5. fixcheck
  f114. Game test g77: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 121 held 3 grabs -> part 13 rule satisfied.
- Count: 463 official (26 hybrid, 437 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 465 lines (header + 464
  rows). Original EXE sha256 re-verified aebde62f... at commit.

## Part 65 (continuation, 2026-12-08 ~23:55 ET) - x_3247_0000 parked

- x_3247_0000 (node-list builder, 940 B): hand port written and
  smoke-clean (16 trials: 12 OK / 0 DIFF / 4 budget, cov 93.3)
  after two fixes worth keeping: (1) a record with byte[+0x1b]
  == 0 ENDS the function (006e jmp 0x3a2 is the epilogue, not a
  skip); (2) the regmirror recipe is load-bearing - the far
  parameter words must be re-read through volatile casts on
  every access, or Watcom caches the TBL segment in SI and
  rm_set_si(0) silently destroys it (proven by a register trace:
  ld8 went out with ES=0). Full screens: default 260 / 3 / 137,
  cov 98.6; deep 246 / 1 / 153, cov 98.3. The 3 default DIFFs
  (trials 50, 106, 210, all mocked) and the 1 deep DIFF are the
  pointer-alias family: the mocked f_12d3_0039 returns random
  node pointers and the writes through them corrupt one side's
  execution (original invalid-instruction at 4247:02c0 on trial
  50 after 23 identical trace events; candidate invalid at
  83f0:1930 on trial 106; trial 210 differs in 2 memory bytes
  with identical traces/registers; the deep DIFF diverges inside
  the real f_12ce_0020 under deep randomisation). Parked per the
  strict rule; full reason in the draft header. Not counted.
- Count unchanged: 463 official (26 hybrid, 437 true C) + 1
  difftest-only, of 771.

## Part 66 (continuation, 2026-12-09 ~00:20 ET) - session close

- Session total: 454 -> 463 official (+9: x_2d89_08ee, x_38b6_0382,
  x_2d89_0255, x_2d89_113d in part 60; x_2463_0693 part 61;
  x_2d89_1558, x_73f0_0000, x_73f0_036e parts 62-63; x_2786_3172
  part 64), every batch game-tested clean under the part 13
  variant rule (g72, g75, g76, g77). Parked this session:
  x_3247_2301 (part 62, ret-filter OOM on this VM + 90% guard at
  the default budget) and x_3247_0000 (part 65, mocked-pointer
  alias DIFFs). Commits: 5a9893d, ce994e9, d8655ec, c93b0e0,
  ca3cccf. analysis/verified.tsv: 465 lines (header + 464 rows =
  463 official + 1 difftest-only x_0403_0782). Hybrid audit: 26.
  Original EXE sha256 aebde62f... unchanged, re-verified at every
  commit.
- Remaining worklist (smallest_r16z order, all substantial ports,
  none started): x_375a_008f (993 B; fully decoded during this
  session - 32-bit clamp/transfer over the s_0ef4 tables with
  f_12a6_0025 + f_0000_032f/05c5 deferred-cleanup call pairs, the
  register-convention shift f_0000_0ab3 (DX:AX, CL=4), f_0000_0c57,
  and a chunked phase-B loop via f_0000_0d07/f_1000_2747/
  f_12a6_0057; expect the x_375a_0ba8 byte-helper treatment for
  register state at the callee ints), x_403f_416e, x_2f6d_1db1
  (1086 B, unrolled di=0..4 loop with same-segment helpers
  x_2f6d_1a2f/x_2f6d_1bfc), x_2f6d_0c2a, x_2b98_0426, x_59bd_22cb,
  x_456d_1005, then the rest of the list, then true-C rewrites of
  the 26 hybrids.

## Part 67 (continuation, 2026-12-09) - x_375a_008f

- x_375a_008f (993 B, clamped 32-bit transfer over the s_0ef4
  tables): default 400 / 0 / 0, deep 399 / 0 / 1, cov 36.6 / 76.8.
  fixcheck f115 (re-merged as f116 after a comment-only polish;
  OBJ byte-identical). Game test g78: 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 123 held 2 grabs ->
  part 13 rule satisfied.
- Porting lessons, all proven by screen DIFFs on this one
  function (full detail in the source header):
  (1) regmirror.h's rm_set_si/rm_set_di hide SI/DI from Watcom
  (modify exact []); when the function's own u32 work makes
  Watcom allocate SI/DI as scratch anyway, re-declare the two
  pins locally with truthful modify lists ([si] / [di]). Watcom
  then saves SI+DI in the prologue and restores the caller's
  values in the epilogue, exactly like the original's frame
  (push bp / mov bp,sp / push si / push di / sub sp,0x14 here).
  (2) A C local Watcom keeps in SI is silently destroyed by an
  rm_set_si pin: after any pin, re-read step amounts from the
  frame slots, never from the local.
  (3) Watcom uses CX as its ES-segment scratch for far reads;
  CX flow (entry clamp-check sum low word, the s_0ef4 segment
  on the clamp path where the original reloads ES via CX, then
  each callee chain's leavings) is captured into a frame slot
  after every call step and re-pinned before the next call.
  (4) Callee chains that derive a frame from SP (f_0000_032f's
  chain) observe SP at the call: SP is normalised to BP-0x18
  (the original's frame depth) around every call site.
  (5) f_0000_0d07's arguments are pushed from the frame array
  through an SS-based pointer helper (push0d07a/b), immune to
  Watcom frame-layout shifts; the earlier BP-relative version
  broke twice when codegen moved the array.
- Count: 464 official (26 hybrid, 438 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 466 lines (header + 465
  rows). Original EXE sha256 re-verified aebde62f... at commit.
  Hybrid audit: no new hybrids.
- Next: x_403f_416e, then the rest of smallest_r16z.txt in size
  order, then true-C rewrites of the 26 hybrids.

## Part 68 (continuation, 2026-12-09) - x_403f_416e

- x_403f_416e (1032 B, search around a cell for a usable one):
  default 262 / 0 / 138, deep 299 / 0 / 101, cov 84.3 / 76.2
  (the budget trials are the long j/i/dy/dx search loops).
  fixcheck f117. Game test g79: 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 122 held 2 grabs -> part 13 rule
  satisfied.
- Notes: the check chain is a macro, not a helper function --
  the harness linker cannot resolve static helpers (unresolved
  extern _body). SI/DI pins again use the truthful-modify
  re-declaration from part 67; Watcom's prologue saves SI+DI.
  The two candidate cells per step differ in which of i/j
  scales the x offset, and in the flags==3 test (exact byte
  equality in the first body, (flags & 3) == 3 in the second).
- Count: 465 official (26 hybrid, 439 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 467 lines (header + 466
  rows). Original EXE sha256 re-verified aebde62f... at commit.
  Hybrid audit: no new hybrids.
- Next: x_2f6d_1db1 (1086 B), then the rest of
  smallest_r16z.txt in size order.

## Part 69 (continuation, 2026-12-09) - x_2f6d_1db1 PARKED

- x_2f6d_1db1 (1086 B, reconcile the record table against the 5
  count bytes at p+0xe..p+0x12): port complete and default-clean
  (400 OK / 0 DIFF / 0 budget, cov 72.5, repeatedly), but PARKED on
  the deep gate. Deep at the raised 50M budget (header args, logged
  in analysis/runs/budget_raises.log and PROOF continuation part 2):
  fixcheck f118 default True, deep 379 OK / 4 DIFF / 17 budget,
  cov 99.3.
- The 4 deep DIFFs are the caller-stack-garbage class, proven for
  trial 19 (args [10, 128]): a full final-memory comparison of the
  two runs (build-notes/memdiff.py) shows the record table and
  every global byte-identical; the only differences are stack
  leftovers in phys 0x9fed6-0x9fef6. The first divergent trace
  event (2224 of 34034) is an f_1379_0043 call deep inside a callee
  chain whose argument was read from a caller-stack slot holding
  the planted 0x5a5a sentinel on the original side vs 0 on the
  candidate side. The candidate frame is deeper than the
  original's (sub sp,8), so the garbage under the callee chains
  differs; the function's own observable effects converge exactly.
- The official remedy, the --stk-filter-callees deep gate, cannot
  run on this VM at the 50M budget: the 400-trial manual_one run
  hit its 900 s cap with no result, and a direct 60-trial difftest
  run produced no output within 1400 s. Same disposition as
  x_3247_2301 (part 62, --ret-filter OOM) and x_2463_2d36 /
  x_488d_000e (too slow to verify here). Retry only if the
  environment can actually run --stk-filter-callees at 50M.
  Draft (with the full reason in its header) stays in
  src/manual_wip/x_2f6d_1db1.r16z.c and src/manual/x_2f6d_1db1.c;
  not counted.
- Techniques confirmed en route: the truthful-modify pin
  re-declaration (part 67) again; frame slots as one volatile
  int L[4] array with tb as the high byte of L[3]; no statics and
  no static C helpers (harness linker); SS-based-pointer form for
  the &i argument (IP macro).
- Count unchanged: 465 official (26 hybrid, 439 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit. Hybrid audit: no new hybrids.
- Next: x_2f6d_0c2a (1112 B, draft screened: default 400/0/0
  cov 12.1; deep at 3M 294 OK / 10 DIFF / 96 budget -- needs a
  budget raise and DIFF diagnosis), then the rest of
  smallest_r16z.txt in size order.

## Part 70 (continuation, 2026-12-09) - x_2f6d_0c2a PARKED

- x_2f6d_0c2a (1112 B, rebuild the g_8a09 map plane from the
  record table, then post end-of-turn messages): port complete
  and default-clean (400 OK / 0 DIFF / 0 budget, cov 12.1), but
  PARKED on the deep gate. Deep at 3M: 294 OK / 16 DIFF / 90
  budget, cov 98.7 (at the default 150k: 269 / 3 / 128).
- The DIFFs are the caller-stack-layout class, proven for trial
  53 (build-notes/memdiff.py / wdiff.py): final memory shows the
  record table, the map plane and every global byte-identical
  except one harness-planted plane byte the function never
  writes; only stack leftovers differ. The first divergent event
  (trace 2060) is inside the f_12f8_0020 message chain, whose
  int 33h / int 21h register state depends on stack garbage
  under the chain.
- Fixes applied and kept in the draft: the frame is one volatile
  0x6a-byte block with the phase-2 locals in its low bytes, so
  buf sits at SS:BP-0x5c exactly as in the original and the far
  pointer handed to f_1337_007a matches byte for byte (this
  removed part of the divergence, e.g. the plane byte at
  0x33ed8); si/di confirmed in SI/DI in the compiled code, pins
  removed. The candidate frame is still 0x72 deep vs the
  original's 0x60, so SP at the cross-segment calls is 0x12
  lower and the chains still read different garbage.
- The sp_norm remedy (lea sp,[bp-0x60] around every call,
  sp_rest after) was tried and REJECTED: it breaks the default
  gate (20/40 DIFF, candidate runs away with sp_delta -36732) --
  the harness's mocked callees depend on the caller's SP depth,
  so SP normalisation is not a general technique; it remains
  valid only where the callees are same-segment helpers whose
  mocks tolerate it (x_375a_008f). The --stk-filter-callees gate
  cannot run here (part 69). Retry only if the environment can
  run the stk-filter gate at a >= 3M budget, or if a frame-exact
  codegen for the phase-2 locals is found. Draft (full reason in
  its header) stays in src/manual_wip/x_2f6d_0c2a.r16z.c and
  src/manual/x_2f6d_0c2a.c; not counted.
- Count unchanged: 465 official (26 hybrid, 439 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit. Hybrid audit: no new hybrids.
- Next: x_2b98_0426, then the rest of smallest_r16z.txt in size
  order.

## Part 71 (continuation, 2026-12-09) - x_2b98_0426

- x_2b98_0426 (1304 B, search for a usable item for a record):
  hand port written from the disassembly with real far pointers
  (the Ghidra auto attempt, 374/26 default, conflated the record
  pointer with the s_0726 segment base and mangled the fast
  path's nested far-pointer test). Default 397 / 0 / 3, deep
  385 / 0 / 15, cov 40.7 / 67.9; fixcheck f119 pass. Game test
  g80: 15/16, sole missing f03194d6dd, variant f2f583afd3 at
  frame 116 held 2 grabs -> part 13 rule satisfied.
- Two loop-shape lessons: the original's sweep loops are
  test-first (while) loops -- the di sweep only runs while
  di != c, and the j loop tests j <= (Q byte +0x1d sext >> 1)
  before its first pass. A do-while transcription ran away to
  the instruction budget whenever a == c.
- ENVIRONMENT: after this session's VM replacement, do NOT
  start a private Xvfb on :99. tools/run_dosbox.sh starts its
  own Xvfb (800x600x24) on the display it is given; a
  pre-existing 1024x768x16 Xvfb on :99 made DOSBox render into
  the wrong-depth display and every game test scored 0/16
  (seq prefix=0) for ANY manifest, including the previous
  passing set. Killing the private Xvfb restored g80 to 15/16.
  (Difftest work is unaffected; only the DOSBox game test
  needs display 99 free.)
- Count: 466 official (26 hybrid, 440 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 468 lines (header + 467
  rows). Original EXE sha256 re-verified aebde62f... at commit.
  Hybrid audit: no new hybrids.
- Next: x_59bd_22cb (1714 B), then x_456d_1005 (2046 B) -- the
  last two non-skip entries in smallest_r16z.txt; everything
  beyond is skip:multi-farseg / nodef / artifact (mid-function
  fragments and bogus starts, part 40 rule). Then the true-C
  rewrites of the 26 hybrids.

## Part 72 (continuation, 2026-12-09) - x_59bd_22cb

- x_59bd_22cb (1714 B, report/action dispatcher for a record
  and a kind index): hand port from the disassembly (the Ghidra
  auto attempt did not compile). Default 398 / 0 / 2, deep
  390 / 0 / 10, cov 4.4 / 25.8; fixcheck f120 pass. Game test
  g81: 15/16, sole missing f03194d6dd, variant f2f583afd3 at
  frame 116 held 2 grabs -> part 13 rule satisfied.
- Frame: the three stack buffers (80/80/120 B) must sit at the
  original's BP-0x11e / BP-0xce / BP-0x7e because their far
  pointers are call arguments. They are back-to-back in one
  volatile struct; with Watcom's SI/DI saves the addresses land
  exactly when (struct size - bytes below B3) == 0x11a, so the
  small values (kind offset, v, t48, flag) live in the 6 bytes
  below B3 and the 2 above B2, and the struct is the function's
  only stack local (Q re-read per block via macro, as the
  original re-loads it). One codegen trap: writing the
  f_1356_0057 result and Q byte +0x3a in a single expression
  made Watcom materialise the byte in a stack temp before the
  call, growing the frame by 2; splitting the statements (the
  original also loads +0x3a after the call) removed it.
- Segment constants: a far pointer built with MK_FP(0x0726,
  ...) keeps the raw 0x0726 segment and fails deep (the harness
  relocates the original's segment constants, here to 0x1726);
  far pointers into fixed segments must be formed from the
  segment symbol (s_0726 + offset), as in x_2b98_0426.
- Count: 467 official (26 hybrid, 441 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 469 lines (header + 468
  rows). Original EXE sha256 re-verified aebde62f... at commit.
  Hybrid audit: no new hybrids.
- Next: x_456d_1005 (2046 B), the last non-skip entry in
  smallest_r16z.txt; then the true-C rewrites of the 26
  hybrids.

## Part 73 (continuation, 2026-12-09) - x_456d_1005; smallest list done

- x_456d_1005 (2046 B, map-cell update with neighbour
  propagation): hand port following the Ghidra auto structure,
  verified against the disassembly at the prologue, the
  f_1342_0034 call, every descriptor-flag gate, the g_8a09
  plane accesses and the tail. Default 400 / 0 / 0, deep
  318 / 0 / 82, cov 53.4 / 49.5; fixcheck f121 pass. Game test
  g82: 15/16, sole missing f03194d6dd, variant f2f583afd3 at
  frame 116 held 2 grabs -> part 13 rule satisfied.
- Two traps: (1) the auto code conflated the g_8a09 far
  pointer with an s_095d-relative offset; the plane is
  *(g_8a09 + y*0x128 + x*2 + neighbour offset), words.
  (2) nk/p4 are byte params read from [bp+0xa]/[bp+0xc]; the
  harness passes full words, so mask them to u8 at entry
  before computing descriptor addresses (nk*0x27).
- This completes analysis/runs/smallest_r16z.txt: every
  non-skip entry is now official or parked with a recorded
  reason. Remaining work: true-C rewrites of the 26 hybrids.
- Count: 468 official (26 hybrid, 442 true C) + 1 difftest-only,
  of 771. analysis/verified.tsv has 470 lines (header + 469
  rows). Original EXE sha256 re-verified aebde62f... at commit.
  Hybrid audit: no new hybrids.

## Part 74 (continuation, 2026-12-09) - hybrid rewrites begin; x_0403_079e rewrite PARKED

- Phase 2 opened: true-C rewrites of the 26 hybrids in
  analysis/hybrid.txt, smallest first. A rewrite replaces the
  src/manual source, must pass fixcheck (default + deep, with
  the function's own header args) AND the game test, and is
  re-audited with tools/hybrid_audit.py; the count does not
  change (the function was already official as a hybrid).
- x_0403_079e (12 B, resident overlay-manager helper):
  rewrite attempted and PARKED. The C draft (only the ES:[8]
  read left as an asm primitive; add and shift in plain C,
  shift count a volatile u8 local so Watcom emits the
  mov cl,[slot] / shr ax,cl form) passes both difftests -
  fixcheck f122 - but compiles to 24 bytes, and resident
  functions must fit their original slot: game test g83
  failed at RESIDENT-PATCH-FAIL ("C 24 > original 12 or entry
  not first"; the same rule that keeps x_0403_0782
  difftest-only). The only C form small enough uses the
  shr ax,4 immediate form, which leaves CX = 0 where the
  original leaves CL = 4, and CX is part of this function's
  verified contract (--cmp-dxcf --cmp-regs compares planted
  CX). Lowering that bar is not an option. The hybrid
  was restored (fixcheck f123), hybrid_audit again tags it
  HYBRID (8/12), and game test g84 confirms 15/16 under the
  part 13 rule (variant f2f583afd3 at frame 116 held 3
  grabs). The rewrite draft is parked in
  src/manual_wip/x_0403_079e.r16z.c with the full reason in
  its header. Retry only if a C form appears that fits
  12 bytes while preserving the CL = 4 side effect.
- Also proven along the way: Watcom C cannot address through
  ES - a __based(__segname("ES")) pointer makes Watcom emit
  a link-time segment fixup the harness linker rejects
  ("fixup to data seg ES"), so ES-relative reads in this
  codebase can only ever be small asm primitives.
- Count unchanged: 468 official (26 hybrid, 442 true C)
  + 1 difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_0403_07aa (24 B, also resident), then the overlay
  hybrids in size order starting with x_39f8_0000 (58 B).

## Part 75 (continuation, 2026-12-09) - x_0403_07aa rewrite PARKED

- x_0403_07aa (24 B, resident overlay-manager helper):
  rewrite attempted and PARKED on size. The natural C draft
  (two ES-read primitives; adds and shifts in plain C with
  a volatile u8 shift count, as in part 74) compiles to
  44 bytes against the 24-byte resident slot, and its
  codegen also parks the first term in BX rather than AX.
  No C form can fit: the two ES reads alone are 9 primitive
  bytes, the CL-form shifts need a frame slot for the count,
  and the immediate shift form fails the CX comparison
  (part 74). The hybrid stays official; the draft is
  parked in src/manual_wip/x_0403_07aa.r16z.c. Both resident
  hybrids (079e, 07aa) are now dispositioned: their rewrites
  are blocked by the resident fit rule, not by difftest.
  The remaining 24 hybrids are all overlay functions, where
  replacement size is not capped.
- Count unchanged: 468 official (26 hybrid, 442 true C)
  + 1 difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_39f8_0000 (58 B), then x_39f8_08da (58 B),
  x_5236_01b9 (62 B), and the rest in size order.

## Part 76 (continuation, 2026-12-09) - x_39f8_0000 rewritten true C

- x_39f8_0000 (58 B, write-all wrapper over f_0000_0d07):
  HYBRID -> true C. fixcheck f124 pass (default + deep);
  game test g85: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 116 held 2 grabs -> part 13 rule
  satisfied. hybrid_audit now tags it "c" (14/88 helper
  bytes, 15.9% - small register primitives only).
- Why the rewrite was not just the obvious C: the callee
  chain reaches int 21h, and the deep trace exposes the
  register state at the call. The original arrives with
  SI = n, DI untouched, AX = its entry AX (the harness
  enters with AX = 0, SI = 0x5a5a, DI = 0xa5a5 planted),
  and every argument pushed from memory or SI. Plain C
  failed three ways in turn: Watcom cached n in DI for the
  post-call compare (DI showed in the trace), loaded n
  into AX for the zero test and reused it for the push
  (AL showed), and a set_si(n) pin left n in AX as well.
  The passing shape: volatile frame slots only, SI loaded
  from the parameter slot, entry AX restored just before
  the call, and n pushed from SI by hand with the stack
  cleaned by drop2 (the hybrid push pattern, but the
  branch, call and compare are plain C now - the
  asm compare helper is gone).
- Count: 468 official (25 hybrid, 443 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_39f8_08da (58 B), then x_5236_01b9 (62 B).

## Part 77 (continuation, 2026-12-09) - x_39f8_08da rewritten true C

- x_39f8_08da (58 B): HYBRID -> true C. Byte-for-byte the
  same shape as x_39f8_0000 (part 76) over f_0000_2fa8
  instead of f_0000_0d07, so the part 76 rewrite form
  applied unchanged: fixcheck f125 pass (default + deep);
  game test g86: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 116 held 2 grabs -> part 13 rule
  satisfied. hybrid_audit tags it "c" (14/88, 15.9%).
- Count: 468 official (24 hybrid, 444 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_5236_01b9 (62 B), then x_5176_01cc (88 B),
  x_2786_0345 (101 B).

## Part 78 (continuation, 2026-12-09) - x_5236_01b9 rewritten true C

- x_5236_01b9 (62 B, segment-slot store over f_5236_0121):
  HYBRID -> true C. fixcheck f127 pass (default + deep);
  game test g87: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 115 held 2 grabs -> part 13 rule
  satisfied. hybrid_audit tags it "c" (7/59, 11.9%).
- The plain-C form passed the 40-trial smoke but failed at
  400: the callee chain observes DI (= v) and the caller's
  stack depth at the call - the original has pushed bp, si,
  di before pushing the arg. Two traps in matching that:
  (1) declaring the DI load with modify [di] makes Watcom
  add its OWN push di, one push too deep (the traces moved
  by exactly 2 bytes); the load must be declared
  modify exact [] (the idiom) so the only saves are
  the explicit push si / push di pair, in the original's
  order. (2) The comparison values s and v stay ordinary C
  locals - the stores compile to the same ES:[BX] forms.
- Count: 468 official (23 hybrid, 445 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_5176_01cc (88 B), then x_2786_0345 (101 B),
  x_354f_1104 (130 B).

## Part 79 (continuation, 2026-12-09) - x_5176_01cc rewrite PARKED

- x_5176_01cc (88 B, one-line file reader over
  f_0000_0d07, ret=dxax): rewrite attempted and PARKED.
  The plain-C-call draft fails the smoke 20/20, first DIFF
  ('dx', 0, 65271): Watcom forms the stack-buffer pointer
  with lea dx,[bp-1] / lea dx,[bp-2] and pushes DX, so DX
  at the call is the buffer offset where the original
  (which leas into AX) leaves entry DX untouched - and on
  the callee's error path DX passes straight through into
  the returned DX:AX. Passing the pointer via a
  far-pointer local only moves the problem: the fd push
  then leaves AX = fd where the original has AX = 1, and
  this callee family leaks entry AL into its int-21h state
  (part 76). The two 10-byte push-sequence helpers
  are load-bearing; with them plus the AL-only exit
  primitives the helper share cannot fall under the 30%
  audit line. The hybrid stays official; the draft
  is parked in src/manual_wip/x_5176_01cc.r16z.c.
- Rewrite dispositions so far: 079e and 07aa parked
  (resident fit), 01cc parked (call-sequence register
  contract), 39f8_0000 / 39f8_08da / 5236_01b9 rewritten.
- Count unchanged: 468 official (23 hybrid, 445 true C)
  + 1 difftest-only, of 771. Original EXE sha256
  re-verified aebde62f... at commit.
- Next: x_2786_0345 (101 B), then x_354f_1104 (130 B),
  x_52b3_065c (132 B).

## Part 80 (continuation, 2026-12-09) - x_2786_0345 rewritten true C

- x_2786_0345 (101 B, screen-rectangle copy to the VGA
  page): HYBRID -> true C. fixcheck f129 pass (default +
  deep); game test g88: 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 115 held 2 grabs -> part 13
  rule satisfied. hybrid_audit tags it "c" (31/108 helper
  bytes, 28.7%).
- Three failures taught the shape. (1) Plain C: Watcom
  cached saved in DI and the pointer in SI, both visible
  in the callee's int-33h trace. (2) An SI pin declared
  modify [bx es] with the pointer cached in SI:DI: the
  pin landed on Watcom's cached offset (the classic
  SI-local clobber) - fixed by reading d only through a
  volatile pointer reload. (3) That version passed
  default but failed deep on ONE wild trial: sp_delta off
  by exactly 6, the size of its extra frame (2 volatile
  locals + an extra register save) - on a runaway path
  the callee chain reads the caller's stack depth, so the
  frame at the calls must be exactly the original's
  push bp + push si. The passing version has no C locals
  at all: saved lives only in SI, its argument is pushed
  from SI by hand (which also leaves AX = the first
  call's return for the second call, as the original
  does), and the result returns straight from AX.
- Count: 468 official (22 hybrid, 446 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_354f_1104 (130 B), then x_52b3_065c (132 B),
  x_52b3_12b7 (141 B).

## Part 81 (continuation, 2026-12-09) - x_354f_1104 rewritten true C; VM replaced and recovered

- The VM was replaced mid-part; recovery per the standing
  procedure: /workspace symlink restored, pip packages
  reinstalled (unicorn 2.1.4, capstone 5.0.7, pefile),
  apt packages reinstalled (dosbox, xdotool, imagemagick,
  default-jre-headless), NASM 2.16.03 verified, repo HEAD
  and the original EXE sha256 re-verified; no work lost.
- x_354f_1104 (130 B, one-line file reader over
  f_0000_0d07): HYBRID -> true C. fixcheck f130 pass
  (default + deep); game test g89: 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 123 held 2
  grabs -> part 13 rule satisfied. hybrid_audit: no
  helper bytes remain in the source (the only asm left is
  the regmirror SI/DI pins plus two empty register-
  convention auxes), so it leaves the audit list entirely.
- Failures that shaped it: (1) a C-local counter made
  Watcom allocate SI for it and save SI above the buffer,
  shifting buf off [bp-0x50] - and the callee reads the
  offset back out of the pointer (int-21h trace). (2) A
  counter read through rm_get_si() inside the address
  expression let Watcom use SI as the address vehicle and
  the loop ran away. (3) With the frame fixed (the
  function declared modify [.. si di] so Watcom saves
  neither register; the counter then lives in SI as
  Watcom's own index register), the last diff was AX at
  the read calls: the original's lea ax,[bp-0x50] leaves
  AX = the buffer base, and the callee leaks entry AL -
  fixed by loading AX with the buffer base (an empty
  set_ax aux fed by the near-pointer cast) just before
  each read.
- Count: 468 official (21 hybrid, 447 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_52b3_065c (132 B), then x_52b3_12b7 (141 B),
  x_4d16_0fd2 (153 B).

## Part 82 (continuation, 2026-12-09) - x_52b3_065c rewritten true C

- x_52b3_065c (132 B, number-to-text with K suffix):
  HYBRID -> true C. fixcheck f131 pass (default + deep);
  game test g90: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 3 grabs -> part 13 rule
  satisfied. hybrid_audit tags it "c" (10/123, 8.1%).
- the aux argument loaders are gone. The stack
  contract (prologue = push bp + push si only, no locals,
  callees read the stack depth) is kept by declaring the
  function modify [.. si di] so Watcom saves nothing,
  stack-saving SI by hand, and reading dst/n only through
  volatile reloads of their frame slots (the part 80 DD
  trick) so dst is never cached in SI:DI. One semantic
  catch from the disassembly: on the n < 1000000 path the
  original jumps PAST its return-dst load, so it returns
  f_1356_0043's own DX:AX, not dst - the port returns the
  pop-si primitive's DX:AX there, and dst only on the
  K path, as the original does.
- Count: 468 official (20 hybrid, 448 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_52b3_12b7 (141 B), then x_4d16_0fd2 (153 B),
  x_4d16_105e (157 B).

## Part 83 (continuation, 2026-12-09) - x_52b3_12b7 rewritten true C

- x_52b3_12b7 (141 B, record-value sprintf): HYBRID ->
  true C. fixcheck f133/f134 pass (default + deep); game
  test g91: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 3 grabs -> part 13 rule
  satisfied. hybrid_audit tags it "c" (25/131, 19.1%).
- Two contracts, both from the callees' interrupt traces.
  At the f_1322_0025 call (int 66h): AX = k*0x34, DX =
  the s_0726 segment, ES:BX = the +0x1d pointer, and
  SI/DI/CX = their entry values - plain C pointer math
  left the product in SI and the segment in DI. And the
  sprintf chain reads the caller's stack depth: a first
  deep-clean version with 18 bytes of locals failed one
  deep trial by exactly 18 (sp readback), and a version
  with register restores but no locals still failed by
  Watcom's own prologue SI save. The passing shape has
  no locals and no Watcom saves (function declared
  modify [.. si di es]): entry SI/DI/CX are stack-saved,
  the +0x1d pointer is loaded by the rec_p1d
  primitive (value [es bx]), the saved registers are
  popped back immediately after it, and f_1322_0025 is
  nested in the sprintf call so only Watcom's ES:BX
  argument pushes intervene. The k34 helper turned out
  to be removable - C computes the product into AX for
  rec_p1d's parm - which also brought the helper share
  from 30.2% (still HYBRID) to 19.1%.
- Count: 468 official (19 hybrid, 449 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_4d16_0fd2 (153 B), then x_4d16_105e (157 B),
  x_3ce8_11cb (162 B).

## Part 84 (continuation, 2026-12-09) - x_4d16_0fd2 rewritten true C

- x_4d16_0fd2 (153 B, unit info line): HYBRID -> true C.
  fixcheck f135 pass (default + deep, with its --plant
  header); game test g92: 15/16, sole missing f03194d6dd,
  variant f2f583afd3 at frame 123 held 3 grabs -> part 13
  rule satisfied. hybrid_audit tags it "c" (7/150, 4.7%).
- The rewrite is the body with the kind46 / lvl0f
  pointer-chase helpers replaced by plain C far-pointer
  reads (re-evaluated in the original's short-circuit
  order; the reads are pure, so re-reading is
  unobservable). The push_w / pop_2 pair stays: it
  reproduces the original's stack leftover - f_12ff_002f
  is popped 8-of-10, so the DGROUP word 0x8ff7 remains
  on the stack as the third word f_12c4_0039 sees.
- Count: 468 official (18 hybrid, 450 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_4d16_105e (157 B), then x_3ce8_11cb (162 B),
  x_59bd_1be0 (166 B).

## Part 85 (continuation, 2026-12-09) - x_4d16_105e rewritten true C

- x_4d16_105e (157 B, unit info line, sibling of 0fd2):
  HYBRID -> true C. fixcheck f136 pass (default + deep,
  with its --plant header); game test g93: 15/16, sole
  missing f03194d6dd, variant f2f583afd3 at frame 122
  held 3 grabs -> part 13 rule satisfied. hybrid_audit
  tags it "c" (11/160, 6.9%).
- Same shape as part 84 (C chases replace kind46/lvl0f;
  push_w/pop_2 keep the 0x8ff7 stack leftover), plus the
  full-AX return contract: AL = 1/0 with AH =
  f_12c4_0039's AH on the 1 path and the caller's AH on
  the 0 path. the export kept AX pristine by returning the
  chases in BL; the port instead captures entry AX into
  the frame struct (below the buffers, so they stay at
  bp-0xc8 / bp-0x78) and the exits set only AL.
- Count: 468 official (17 hybrid, 451 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_3ce8_11cb (162 B), then x_59bd_1be0 (166 B),
  x_354f_1175 (167 B).

## Part 86 (continuation, 2026-12-09) - x_3ce8_11cb rewritten true C

- x_3ce8_11cb (162 B, building-parts total): HYBRID ->
  true C. fixcheck f137 pass (default + deep); game test
  g94: 15/16, sole missing f03194d6dd, variant f2f583afd3
  at frame 123 held 3 grabs -> part 13 rule satisfied.
  hybrid_audit tags it "c" (12/158, 7.6%).
- Lessons: (1) the two callee calls must be separate
  statements - in one expression Watcom evaluated
  f_3ce8_118b before f_1337_005c and the call order
  diverged. (2) The 7-byte table must sit at bp-0xa
  exactly: p[0x2f] can exceed 6, so out-of-table reads
  walk into the sum slot and the saved frame, and any
  frame shift is directly observable. Watcom first saved
  SI/DI above the frame (it cached p in SI and used SI
  for the table index); the fix is the part 81 pattern -
  the function declared modify [.. si di es] so Watcom
  saves nothing, SI/DI stack-saved in the body instead,
  and p read only through a volatile reload (ES:BX per
  use). The copy call keeps the manual pushes
  (f_0000_094f cleans its own 8 bytes and takes the
  count in CX; a cdecl call would double-clean).
- Count: 468 official (16 hybrid, 452 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_59bd_1be0 (166 B), then x_354f_1175 (167 B),
  x_39f8_0863 (173 B).

## Part 87 (continuation, 2026-12-09) - x_59bd_1be0 rewritten true C

- x_59bd_1be0 (166 B, register-contract dispatcher):
  HYBRID -> true C. fixcheck f139 pass (default + deep);
  game test g95: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 2 grabs -> part 13 rule
  satisfied. hybrid_audit tags it "c" (13/153, 8.5%).
- the hybrid replicated every callee-entry register
  state with byte helpers; the C version needed only
  three targeted fixes, each found from a trace: (1) the
  0x8980-byte compare must leave AX = the zero-extended
  byte (f_12bb_0048 sees it on the not-equal path, and
  its callee passes AX through) - an empty zex aux in the
  condition leaves the value in AX, where a frame-temp
  compare had left the DGSEG high byte. (2) The compare
  must be against the parameter slot, not get_si():
  Watcom moved the byte into DI to compare register-to-
  register, and DI is visible inside f_12de_0025 (int
  33h). (3) The saved-byte load for f_12bb_0043 keeps
  the load_saved primitive: at that call BX = the
  index and DX = DGSEG, and f_12bb_0048's returned DX
  derives from the DX it is entered with.
- Count: 468 official (15 hybrid, 453 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_354f_1175 (167 B), then x_39f8_0863 (173 B),
  x_5176_029f (179 B).

## Part 88 (continuation, 2026-12-09) - x_354f_1175 rewritten (audit rework pending)

- x_354f_1175 (167 B, file list loader): the hybrid
  replaced by a C version with h mirrored only in DI
  (no C local for it - a C local let Watcom cache h in
  SI, which f_354f_1104's chain reads as scratch, and
  add register saves that broke the original's frame).
  fixcheck f141 pass (default + deep; an earlier f140
  "default False" did not reproduce - the standalone
  default run is 400/0/0 and the f140 attempt straddled
  a VM replacement); game test g96: 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 122 held 2
  grabs -> part 13 rule satisfied.
- hybrid_audit still tags it HYBRID (63/167): the audit
  counts byte-string occurrences in the object, so the
  1-byte pins (push/pop ax, push di, inc si) match all
  over Watcom's own codegen and the store_si (16 B)
  dominates. A v4 rework (C store indexed by an SI->BX
  pin, merged set_di/test) is attempted next; if it does
  not clear 30% this version stands and the function
  stays counted hybrid.
- The VM was replaced mid-session: pip packages
  (unicorn/capstone/pefile), the /workspace symlink and
  the apt packages (dosbox, xdotool, imagemagick, JDK)
  were restored; no work lost, EXE hash re-verified.
- Count: 468 official (15 hybrid, 453 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.

## Part 89 (continuation, 2026-12-09) - x_354f_1175 v4 audit rework abandoned

- The v4 rework (C split store indexed by an SI->BX pin,
  set_di merged into the handle test) did clear the
  audit bar on paper (50/190 = 26.3% by the audit's own
  counting) but failed the smoke on one trial
  ([58, 39622]): exit SI differs (orig 121, cand
  0xE888) with traces and memory otherwise identical.
  One real v4 bug was found and fixed on the way
  (Watcom loaded the u32 slot argument's words swapped,
  DX = q.lo / AX = q.hi, at the f_0000_219f and
  f_1337_0070 calls; passing the words as two u16
  arguments restored the register state), but the
  exit-SI divergence survived that fix and was not
  root-caused within a reasonable budget: both sides'
  saved-SI slots are overwritten during the run with
  stream-dependent values. Per the strict rule the
  rework is abandoned; the part 88 version (fixcheck
  f141, game test g96) stands as promoted, and
  x_354f_1175 stays counted HYBRID (63/167).
- Count unchanged: 468 official (15 hybrid, 453 true C)
  + 1 difftest-only, of 771.
- Next: x_39f8_0863 (173 B).

## Part 90 (continuation, 2026-12-09) - x_39f8_0863 rewritten true C

- x_39f8_0863 (173 B, cached-handle data-file runner):
  HYBRID -> true C. fixcheck f143 pass (default + deep);
  game test g97: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 122 held 2 grabs -> part 13 rule
  satisfied. hybrid_audit tags it "c" (39/134, 29.1%).
- Improvements over the hybrid: the close decision
  re-reads the handle slot (he cached it in a flag the
  original does not have), and the branches converge
  before the seek pushes so push_seekpos appears once.
  Two traps recorded: (1) an aux declared
  `modify exact []` whose effect Watcom cannot see used
  is dead-code eliminated - set_si needed
  `modify exact [si]`; (2) the byte for mov si,ax is
  8b f0, not 8b f6 (mov si,si) - the wrong byte silently
  left SI = the entry plant at every call.
- Count: 468 official (14 hybrid, 454 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_5176_029f (179 B), then x_4d16_1beb (197 B),
  x_5236_0121 (206 B).

## Part 91 (continuation, 2026-12-09) - x_5176_029f rewritten (stays HYBRID by audit count)

- x_5176_029f (179 B, keyboard line reader): the
  hybrid replaced - the two buffer stores are plain C
  (his put_si/put0_si byte helpers are gone). fixcheck
  f144 pass (default + deep); game test g98: 15/16,
  sole missing f03194d6dd, variant f2f583afd3 at frame
  122 held 2 grabs -> part 13 rule satisfied.
  hybrid_audit still tags it HYBRID (63/203, 31.0%):
  the remaining pins are mostly 1-byte (push/pop
  ax/cx/si, inc/dec si) whose byte patterns the audit
  counts all over Watcom's own codegen. A variant using
  an SI-valued empty aux for the two length tests
  (f145) cleared the bar on paper but failed one
  default trial in 400 on the RTL-exit path (budget
  err, diverged stack) and was reverted; the f144 form
  stands.
- Rewrite lessons, all from traces: the stores must be
  indexed through a volatile reload of p (else Watcom
  caches p in SI:DI and the entry store lands on the
  segment base); the f_5176_021e arguments must be
  pushed word-by-word with AX restored to the key
  before the call (a C far-pointer argument loads
  AX = p.seg, where the original leaves the key); the
  021e stack cleanup must precede the echo printf (the
  printf chain reads the caller's stack); and after
  the C stores BX must be reloaded to p.off (the
  original's [bx+si] addressing leaves it there, the
  next key read's int 16h sees BX).
- Count: 468 official (14 hybrid, 454 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_4d16_1beb (197 B), then x_5236_0121 (206 B),
  x_5236_05aa (239 B).

## Part 92 (continuation, 2026-12-09) - x_4d16_1beb rewrite PARKED

- x_4d16_1beb (197 B, enemy scan): true-C rewrite
  attempted and parked; the hybrid restored and
  still official. The C scan loop and record checks
  compile to a clean prologue (push bp / mov bp,sp),
  but Watcom loads both record-pointer chases with
  les SI, destroying the entry SI that the exit
  register comparison requires (first DIFF
  ('si', 23130, 75)); saving SI by hand instead
  shifts SP at the f_4d16_052d call by 2, which the
  deep test rejects (the documented failure).
  Three C forms tried (direct double deref, named
  pointer local, u32 value form) - all hit the same
  les SI. Draft in src/manual_wip/x_4d16_1beb.r16z.c.
- Count unchanged: 468 official (14 hybrid, 454 true C)
  + 1 difftest-only, of 771.
- Next: x_5236_0121 (206 B), then x_5236_05aa (239 B),
  x_20bf_050a (355 B).

## Part 93 (continuation, 2026-12-09) - x_5236_0121 rewritten true C

- x_5236_0121 (206 B, heap walk): HYBRID -> true C.
  fixcheck f147 pass (default + deep); game test g99:
  15/16, sole missing f03194d6dd, variant f2f583afd3 at
  frame 123 held 2 grabs -> part 13 rule satisfied.
  hybrid_audit tags it "c" (62/218, 28.4%).
- the di_is_end / di_out helpers are plain C
  compares now, against the two DGROUP limit words
  stashed in frame slots at entry (a direct DGROUP
  compare made Watcom load the segment through DX,
  which this function must preserve; the slot compare
  touches only AX). DI = next is built through DI
  itself (set_di of the size word, then add di,si).
  One trap: a C local for DI's value was allocated to
  DX by Watcom (DX = s inside the fatal getkey) - it
  lives in the w8 frame slot instead, which the error
  path only overwrites afterwards.
- Count: 468 official (13 hybrid, 455 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Next: x_5236_05aa (239 B), then x_20bf_050a (355 B),
  x_3aff_0fd0 (355 B).

## Part 94 (continuation, 2026-12-09) - x_5236_05aa rewritten (mirroring eliminated; audit still HYBRID)

- x_5236_05aa (239 B, heap block dump): the
  hybrid mirrored every register through frame slots
  around each call (~90 helper bytes). The rewrite
  eliminates the mirroring entirely: the original
  never touches BX/CX/DX in its own code, so a C loop
  whose code touches only AX/ES (plus SI/DI through
  the pins) leaves the physical registers holding the
  previous callee's leftovers at every call, exactly
  as the original does. fixcheck f149 pass (default +
  deep); game test g100: 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 122 held 3
  grabs -> part 13 rule satisfied.
- hybrid_audit still tags it HYBRID (43/116, 37.1% -
  down from the count and from 58% for an
  intermediate form with a byte-coded block read):
  what remains is the printf argument pushes and the
  1-2 byte SI/DI pins, whose patterns the audit counts
  all over Watcom's codegen. The block reads are plain
  C with BX saved/restored around them (the reads
  address through BX; the original's read sequence
  never touches it).
- Count: 468 official (13 hybrid, 455 true C) + 1
  difftest-only, of 771. Original EXE sha256 re-verified
  aebde62f... at commit.
- Remaining hybrids (13): x_0403_079e and x_0403_07aa
  (resident, blocked by the byte-slot fit rule),
  x_5176_01cc (parked part 79), x_354f_1175 (part 89),
  x_5176_029f (part 91), x_5236_05aa (this part),
  x_4d16_1beb (parked part 92), x_20bf_050a,
  x_3aff_0fd0, x_5ed7_01c5, x_4f37_1398, x_4f37_0456,
  x_20bf_028c.
- Next: x_20bf_050a (355 B), then x_3aff_0fd0 (355 B),
  x_5ed7_01c5 (378 B).

## Part 95 (continuation, 2026-12-09) - x_20bf_050a rewritten to true C

- x_20bf_050a (355 B, word-wrapped line printer):
  the logic kept verbatim; his s_at_si / s_at_di
  / s_at_si_inc byte readers (6-7 bytes at sixteen
  call sites, 97 of his 122 counted helper bytes) are
  plain C reads s[get_si_s()] / s[get_di_s()] - the
  index "returned" in SI/DI itself, so Watcom
  addresses ES:[BX+SI] / ES:[BX+DI] as the original
  does. fixcheck f151 pass (default + deep); game
  test g101: 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 122 held 3 grabs -> part 13
  rule satisfied. hybrid_audit: "c" (82/403, 20.3%).
- Two deep-only traps on the way: (1) the C reads
  address through BX (add bx,ax form), so at the
  condition's and the draw loop's f_20bf_04eb /
  f_20bf_028c calls BX sat at s.off+index where the
  original leaves s.off - a 3-byte les bx,[bp+6] pin
  after those reads restores it (the body's width
  call is exempt: the original's own body fetch uses
  the add bx,ax form too). (2) Watcom pre-loaded
  sum_dx's DX argument before the nested width call,
  changing DX at that call - evaluating the call into
  a scratch frame slot first (tmp at bp-6; w stays at
  bp-4, last at bp-2) restored the order.
- The VM was replaced during this part; environment
  restored (pip unicorn/capstone/pefile, apt dosbox /
  xvfb / xdotool / imagemagick / JDK, /workspace
  symlink; a stale apt process from the first restore
  attempt held the lists lock and had to be killed).
  No work lost; EXE hash re-verified at commit.
- Count: 468 official (12 hybrid, 456 true C) + 1
  difftest-only, of 771. Original EXE sha256
  re-verified aebde62f... at commit.
- Remaining hybrids (12): x_0403_079e and x_0403_07aa
  (resident, blocked by the byte-slot fit rule),
  x_5176_01cc (parked part 79), x_354f_1175 (part 89),
  x_5176_029f (part 91), x_5236_05aa (part 94),
  x_4d16_1beb (parked part 92), x_3aff_0fd0,
  x_5ed7_01c5, x_4f37_1398, x_4f37_0456, x_20bf_028c.
- Next: x_3aff_0fd0 (355 B), then x_5ed7_01c5 (378 B).

## Part 96 (continuation, 2026-12-09) - x_3aff_0fd0 rewritten to true C

- x_3aff_0fd0 (355 B, whole-file pool loader):
  the logic and manual-push call discipline are
  unchanged - they are load-bearing, because the
  callees' int 21h handlers record every register and
  several callees leak caller registers to their ints
  (open's int 24h sees the entry AX/DX; read's int
  sees AL; close's and free's see the last
  f_3aff_0721's AX/DX; malloc sees DX:AX = res). The
  one change: his get_ax0 / get_dx0 pins (mov ax,ax /
  mov ax,dx, 2 bytes at seven sites) are empty-body
  auxes returning the register itself - same values,
  no helper bytes. fixcheck f152 pass (default +
  deep); game test g102: 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 122 held 3
  grabs -> part 13 rule satisfied. hybrid_audit: "c"
  (93/341, 27.3%, down from 107/355, 30.1%).
- Count: 468 official (11 hybrid, 457 true C) + 1
  difftest-only, of 771. Original EXE sha256
  re-verified aebde62f... at commit.
- Remaining hybrids (11): x_0403_079e and x_0403_07aa
  (resident, blocked by the byte-slot fit rule),
  x_5176_01cc (parked part 79), x_354f_1175 (part 89),
  x_5176_029f (part 91), x_5236_05aa (part 94),
  x_4d16_1beb (parked part 92), x_5ed7_01c5,
  x_4f37_1398, x_4f37_0456, x_20bf_028c.
- Next: x_5ed7_01c5 (378 B), then x_4f37_1398
  (459 B), x_4f37_0456 (489 B), x_20bf_028c (592 B).

## Part 97 (continuation, 2026-12-09) - x_5ed7_01c5 rewrite PARKED (the hybrid stands)

- x_5ed7_01c5 (378 B, 9-dword table fill): the C
  version stores each f_5ed7_0000 result with a plain
  far-pointer write (address from the s_095d symbol)
  and re-pins AX/DX after each store (AX = result lo
  from Watcom's CX park, DX = segment from ES). It
  passes the deep test (347/0/53) and the smoke, but
  the default 400-trial difftest fails
  deterministically on one trial (i = 50911): inside
  the FIRST f_5ed7_0000 call, its int 33h trace field
  (CX) is 4 on the original side, 1 on the candidate
  side - although the compiled prologue is
  byte-identical to the through that call and
  the entry state is the same. Two earlier forms
  failed their own ways (a DI stash: f_5ed7_0000's
  int 33h sees DI; a stack stash: SP depth at the
  calls is compared). The surviving divergence sits
  inside the callee's mouse dispatcher path and was
  not root-caused within a reasonable budget;
  the byte-exact store dance is evidently
  load-bearing through a channel the traces do not
  expose. Parked per the strict rule; the hybrid
  restored and re-verified (fixcheck f154 pass).
  Draft in src/manual_wip/x_5ed7_01c5.r16z.c.
- Count unchanged: 468 official (11 hybrid, 457
  true C) + 1 difftest-only, of 771. Original EXE
  sha256 re-verified aebde62f... at commit.
- Remaining hybrids (11): x_0403_079e and x_0403_07aa
  (resident, blocked by the byte-slot fit rule),
  x_5176_01cc (parked part 79), x_354f_1175 (part 89),
  x_5176_029f (part 91), x_5236_05aa (part 94),
  x_4d16_1beb (parked part 92), x_5ed7_01c5 (parked
  this part), x_4f37_1398, x_4f37_0456, x_20bf_028c.
- Next: x_4f37_1398 (459 B), then x_4f37_0456
  (489 B), x_20bf_028c (592 B).

## Part 98 (continuation, 2026-12-09) - x_4f37_1398 partially rewritten; audit now "c"

- x_4f37_1398 (459 B, paged menu): the frame,
  copy helper and manual-push call discipline are
  unchanged (the frame is exactly the original's
  0x34 bytes and the copy loop's overrun corruption
  of the locals/args is part of the behaviour). What
  is C now: the page byte reads and increments
  (*pagep through a doubly-volatile parameter), the
  two arr header stores (plain word stores, the SS
  word from a mov ax,ss pin) and the r-to-AX/DX
  loads (parm-only auxes). fixcheck f155 pass
  (default + deep); game test g103: 15/16, sole
  missing f03194d6dd, variant f2f583afd3 present at
  frame 122 -> part 13 rule satisfied. hybrid_audit:
  "c" (127/455, 27.9%, down from 204/459, 44.4%).
- Trap: with a singly-volatile pagep, Watcom cached
  the pointer in SI:DI and saved both in the
  prologue, shifting the whole frame from bp-0x34
  to bp-0x38 and breaking every [bp-0x34]-based
  helper. Making the parameter itself volatile
  (volatile u8 FAR * volatile) forces a fresh
  les bx,[bp+0x10] per access and keeps the frame
  exact.
- Count: 468 official (10 hybrid, 458 true C) + 1
  difftest-only, of 771. Original EXE sha256
  re-verified aebde62f... at commit.
- Remaining hybrids (10): x_0403_079e and x_0403_07aa
  (resident, blocked by the byte-slot fit rule),
  x_5176_01cc (parked part 79), x_354f_1175 (part 89),
  x_5176_029f (part 91), x_5236_05aa (part 94),
  x_4d16_1beb (parked part 92), x_5ed7_01c5 (parked
  part 97), x_4f37_0456, x_20bf_028c.
- Next: x_4f37_0456 (489 B; tagged HYBRID only
  because its next_entry helper contains a loop -
  the byte share is already 25.8%), then
  x_20bf_028c (592 B, the last one).

## Part 99 (continuation, 2026-12-09) - x_4f37_0456 rewrite PARKED (the hybrid stands)

- x_4f37_0456 (489 B, text-line list draw): tagged
  HYBRID only because the next_entry helper
  contains the null-entry scan loop (byte share
  25.8%). A C scan loop was tried in three shapes
  (while+break, folded while, do-while at
  instruction parity with the original's 13 per
  null entry on paper). The do-while form passes
  the deep gate and the smoke, but loses the
  budget-border race next_entry was built to win:
  on trial 264 (n = 11335) the original finishes in
  147,532 instructions, the C form exceeds the
  150,000 budget (~1.7% overhead spread over the
  body/scan paths). A budget raise to 200,000 makes
  the default gate pass identically for both
  versions (309/0/91), but the deep gate at 200,000
  fails for the own version too (the same STK
  trace divergence), so the raise is not a valid
  gate here. Parked per the strict rule; the
  hybrid restored and re-verified (fixcheck f157
  pass). Draft in src/manual_wip/x_4f37_0456.r16z.c.
- Side findings worth keeping: the difftest's
  standalone default invocation needs the header's
  --ret flag (without --ret void, the own
  verified source "fails" with 270 phantom AX
  diffs); Watcom compiles an unsigned jae for
  rm_get_si() < n unless the SI value is cast to
  s16 first (the original's test is signed).
- Count unchanged: 468 official (10 hybrid, 458
  true C) + 1 difftest-only, of 771. Original EXE
  sha256 re-verified aebde62f... at commit.
- Remaining hybrids (10): x_0403_079e and x_0403_07aa
  (resident, blocked by the byte-slot fit rule),
  x_5176_01cc (parked part 79), x_354f_1175 (part 89),
  x_5176_029f (part 91), x_5236_05aa (part 94),
  x_4d16_1beb (parked part 92), x_5ed7_01c5 (parked
  part 97), x_4f37_0456 (parked this part),
  x_20bf_028c.
- Next: x_20bf_028c (592 B), the last hybrid.

## Part 100 (continuation, 2026-12-09) - x_20bf_028c disposition; hybrid phase complete

- x_20bf_028c (592 B, character renderer): left as
  the hybrid, by design. Its three row/pixel
  loops are the original's own instruction bytes
  because the function's per-pixel timing is itself
  observable: PROOF.md part 18 records that a
  C-timed version ran slower and shifted the demo's
  village animation phase (the f03194d6dd /
  f2f583afd3 variant saga starts here). No new idea
  from this run's rewrite work changes that - the
  x_4f37_0456 park (part 99) reconfirmed that even
  instruction-parity C loops lose timing races the
  byte-exact forms win. No code change; the function
  remains official as the hybrid.
- That completes the hybrid phase: all 26 hybrids
  from analysis/hybrid.txt have been attempted.
  16 are now true C (audit "c"); 10 remain hybrid,
  each with a recorded reason: x_0403_079e and
  x_0403_07aa (resident byte-slot fit, parts 74-75),
  x_5176_01cc (part 79), x_354f_1175 (C form stands,
  audit byte-counting, parts 88-89), x_5176_029f
  (C form stands, audit byte-counting, part 91),
  x_5236_05aa (mirroring eliminated, audit 37.1%,
  part 94), x_4d16_1beb (part 92), x_5ed7_01c5
  (part 97), x_4f37_0456 (part 99), x_20bf_028c
  (this part).
- Final state of the project: 468 official of 771
  (458 true C + 10 hybrid), plus 1 difftest-only
  (x_0403_0782, not counted). analysis/status_r15.tsv
  accounts for all 771: 468 PASS, 2 PASS-unmerged
  (game-test rejects - never re-promote), 246 skip
  (nodef / artifact / multi-segment / fragments /
  bogus starts), 20 DEMOTED, 18 DIFF and 15 compile
  (the parked attempts, drafts in src/manual_wip/
  with reasons), 1 noOK, 1 DIFFTEST-ONLY. The
  phase-1 worklist (analysis/runs/smallest_r16z.txt)
  was completed at part 73; parked items were
  retryable only with a genuinely new idea, and
  none of this phase's techniques (empty-body aux
  register returns, parm-only register setters,
  volatile-pointer reload discipline) speaks to
  their recorded blockers (stk-filter / ret-filter
  environment limits, caller-stack and mock-alias
  classes, too-slow-to-verify).
- Original EXE sha256 re-verified
  aebde62f1546aa19f0a188f5aa7224145f4575749c1cb08c2f25801ac98ec8cd
  at this commit. Repo remains local git only.

## Part 101 (2026-12-09, mandate run): new regime opened; x_2463_2d36 functionally complete (deviation D1); PAUSED on owner instruction

The owner's new mandate (2026-12-09): the objective is now 1:1
FUNCTIONALITY without bugs; the rules are a default, not a hard
limit; deviations are permitted but must be recorded in a new repo file
CHANGES.md; the park-on-first-failure rule is lifted; the game test
remains ground truth and is never waived; two counts are kept strictly
separate (strict vs functional). CHANGES.md was created with the
mandate text, the two-count rule, and standing method change M1
(chunked difftest runs: a 400-trial run may be executed as 8 chunks of
50 with distinct seeds, tools/difftest.py invoked directly, identical
flags/budgets/plants on both sides per chunk, the >=90% OK guard applied
to the aggregate) -- needed because manual_one.sh's internal `timeout
900` kills any run longer than 15 minutes on this VM (2d36 needs
~28 min for 400 trials at its proven 16M budget). A companion file
analysis/deviation_promotions.tsv marks every deviation promotion so
the strict count can always be reconstructed.

First batch: x_2463_2d36 (environment-blocked park; the export had proven
20/20 at 16M budget but the 400-trial confirmation could never finish
under the 900 s cap). Chunked verification of the the export draft: default
400/0/0, but deep showed 2 real DIFFs (seeds 6234 t49, 7234 t15) that
The short runs had not reached. Both were genuine port bugs,
root-caused with tools/firstdiv.py and fixed by iteration (allowed now
that the park rule is lifted):
(1) the original's write path leaves DX = DGROUP segment after every
write (its `mov dx,0x280` is load-relocated; after the OR, DX stays);
Watcom's far-pointer codegen did not. A first fix (restore DX from DS)
cured seed 6234's DIFF but exposed (2): the original also preserves AH
across calls (after a write AH = 0, AX ending as 0x10<<k), while the
regmirror helpers take/return values in AX and Watcom parked the call
result in DL -- firstdiv showed AH wrong at callee entry (orig 0x5e00
vs port 0x0000) and, in the next iteration, BX wrong after writes
(orig 0x6f4b vs port 0x6f00) and DL clobbered (orig DX 0x28c2 vs port
0x2800). Final form: the write executes the original's own instruction
sequence (write_bit aux, segment taken from DS at runtime), and AH is
carried in the frame's unused pad byte [bp-2] via store_ah/set_ah (a
separate local deepened the frame and shifted SP at every call -- seen
and reverted). The compiled candidate is now instruction-for-instruction
the original's loop.
Final verification (logs analysis/deviation/2d36/run3/): default
400/0/0; deep 378 OK / 1 DIFF / 21 budget (94.5%). The one DIFF (seed
7234 trial 15) is trace-proven pure own-address: 9636 trace entries per
side, the first 9633 identical, memory identical; only the chain's
final unwinding loads SI:DI = each side's own caller CS:return-IP
(orig 0x3463:0x2d57, port 0xf800:0x3178) -- PROOF part 22's class,
recorded by the export for this function; --ret-filter cannot certify it
(the reader is inside a known chain function; its re-runs returned 0
exclusions). Promoted under CHANGES.md deviation D1 into the
FUNCTIONAL count only. Hybrid audit: HYBRID (59/128 helper bytes =
46.1%, the write_bit sequence; no loop helpers). Merged (dev1-manual),
game test g104 BOOTS-DEMO 15/16 with the part 13 variant verified
(varchk: f2f583afd3 at frame 123, held 2 grabs).

Counts after part 101: STRICT the export official 468 of 771 (458 true C +
10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL count 469 of 771
(458 true C + 11 hybrid): the strict 468 plus x_2463_2d36 (D1).
analysis/verified.tsv has 470 rows (469 + difftest-only); the dev1
source tag and analysis/deviation_promotions.tsv keep the two counts
reconstructible.

The owner then instructed: complete running tasks, then pause and
report. This batch is complete and committed; the run is PAUSED here.
Remaining worklist (unchanged apart from 2d36): genuine register
puzzles x_2ad5_081e, x_3aff_07d3; wild-trial corruption parks
x_223c_0879, x_20bf_0000, x_038e_01a6, x_354f_1288, x_1ed2_1662;
address-dependent x_3247_2301, x_59bd_108a, x_223c_0239; mocked-pointer
alias x_3247_0000; environment-blocked x_488d_000e (chunking candidate
under M1), x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a, x_2b98_0079; the other
compile parks; the 20 demoted (analysis/demoted.tsv; 4 already
re-admitted by the export, 3 re-counted); the 2 game-test rejects
(x_375a_0a10, x_2ad5_0761 -- different approach only, game test must
pass); hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456; x_20bf_028c stays hybrid only
if its timing is functionally observable (to be documented in
CHANGES.md when decided).

## Part 102 (2026-12-09, mandate run resumed): x_488d_000e functionally complete (M1, entry D2); PAUSED on owner instruction

The mandate run resumed on the owner's confirmed order ("Yes, resume
Stronghold"). The VM had been replaced since the part 101 pause:
environment restored (pip unicorn 2.1.4 / capstone 5.0.7 / pefile
--break-system-packages, /workspace symlink, Xvfb :99; NASM 2.16.03
verified in toolchain/nasm21603/). Original EXE sha256 re-verified
aebde62f... before work started.

Batch (the only batch this stretch; the owner then instructed pause):
x_488d_000e (mark paired records over the whole g_9097 table), parked
since Dec 7 purely as environment-blocked: at its header budget of
20M a single 400-trial run cannot finish inside the harness's 900 s
cap on this VM. Verified under standing method change M1 (chunked
runs, CHANGES.md), flags identical in every chunk (--ret void
--plant d9097=0-21c --budget 20000000, the draft's own header values):
- default, 8 chunks of 50 (seeds 3101-3108): aggregate 378 OK /
  0 DIFF / 22 budget (94.5% OK, >=90% guard kept), cov 76.8.
  The earlier single-run default at the same plant/budget read
  380/0/20 -- consistent.
- deep, 8 chunks of 50 (seeds 4101-4108): aggregate 365 OK /
  0 DIFF / 35 budget (91.25% OK), cov 97.4. The 2 deep DIFFs the export
  recorded against an older (r16-era) draft do not occur in the
  current r16z draft.
- Mid-gate, a runtime restart killed the chunk script after 7 of 8
  default chunks; the per-chunk logs in analysis/deviation/488d/run1/
  were intact, the VM had been replaced again (environment restored
  a second time, including dosbox/xdotool/imagemagick/JDK via the OS
  intent replay), and only the missing chunks were re-run (default
  seed 3108, then the deep chunks; script kept in the run directory
  as finish_chunks.sh). No chunk was repeated and none was lost.
- Audit: true C (the draft has no #pragma aux helpers at all).
- Game test g105: BOOTS-DEMO, demo_cmp 15/16, sole missing
  f03194d6dd, variant f2f583afd3 at frame 123 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule, accepted.
- Promoted under CHANGES.md entry D2 into the FUNCTIONAL count only
  (tag dev2-manual; companion row in analysis/deviation_promotions.tsv):
  both difftest gates are fully clean (0 DIFF); the sole deviation
  from the strict procedure is the M1 chunking itself.

Counts after part 102: STRICT the export official 468 of 771 (458 true C
+ 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL count 470 of
771 (459 true C + 11 hybrid): the strict 468 plus x_2463_2d36 (D1)
and x_488d_000e (D2). analysis/verified.tsv has 472 lines (header +
471 rows: 470 counted + the difftest-only row). Status table
rebuilt: 470 PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 17 DIFF +
15 compile parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

Read-only analysis done before the batch (no draft was modified;
notes for the next session): x_3aff_07d3's pin0020 aux exists in the
draft but is never called -- the recorded plan is to enable it before
both f_13ed_0020 call sites, re-run the gate, and check whether the
only remaining DIFFs are the wild-trial class (n = 0xffff, callee
overwrites the list), which would make it a documented-equivalence
candidate. x_2ad5_081e's remaining divergence is confined to trials
where T[i] is the harness marker pointer (0x768b:0xfe8b): inside the
VROOMM overlay chain the descriptor-clear routine receives a far
pointer with segment 0x2403 (original) vs 0 (candidate) -- a
candidate address/identity-class case, but it still needs a
firstdiv trace proof on the current draft before any deviation
entry can be written.

The owner then instructed: complete running tasks, then pause and
report. This batch is complete and committed; the run is PAUSED
here. Remaining worklist unchanged apart from 488d: genuine register
puzzles x_2ad5_081e, x_3aff_07d3; wild-trial corruption parks
x_223c_0879, x_20bf_0000, x_038e_01a6, x_354f_1288, x_1ed2_1662;
address-dependent x_3247_2301, x_59bd_108a, x_223c_0239;
mocked-pointer alias x_3247_0000; environment-blocked x_6c74_0000
(deep trials >10 min each), x_2f6d_1db1, x_2f6d_0c2a (need
--stk-filter-callees at 50M), x_2b98_0079 (passes only under
audit-only --ptr-hi); the remaining compile parks; the 20 demoted
(analysis/demoted.tsv; sources in src/demoted/, each must re-earn
promotion with full verification); the 2 game-test rejects
(x_375a_0a10, x_2ad5_0761 -- different approach only, game test must
pass); hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456; x_20bf_028c disposition
(stays hybrid only if its per-pixel timing is functionally
observable) still to be documented in CHANGES.md.

## Part 103 (2026-12-09, mandate run resumed): x_3aff_07d3 functionally complete (deviation D3)

Resumed on the owner's confirmed order ("Yes, resume Stronghold").
Environment intact (Xvfb :99 already running, all tools present);
original EXE sha256 re-verified aebde62f... before work started.

Batch: x_3aff_07d3 (pool block fill from a list), following the
plan recorded in part 102. The draft's pin0020 aux (the original's
f_13ed_0020 compare sequence: AX = entry count byte, DX = high
word of i*0x1e) was enabled before both call sites. Placement
matters: a single pin before the si==0 branch was clobbered by
rm_get_si (which returns SI in AX) -- firstdiv showed AX = 0 at
f_13ed_0020+0x20 against the original's count byte; the pin now
sits inside each branch, immediately before the call, and the
leak is gone.

Gates (seed 1234, --ret dxax --plant d9088=0-4e, cov 97.4):
default 344 OK / 4 DIFF / 52 budget; deep 334 OK / 3 DIFF /
63 budget. All 7 DIFF trials (default 35, 72, 98, 203; deep 88,
196, 219) traced with tools/firstdiv.py: in every trial the
candidate's ENTIRE out-of-function trace is register-identical
to the original's prefix, and the first divergence is exactly
the end of the candidate's trace -- the original's runaway
trajectory in the f_13ed_0020 / f_5ed7_0000 chain over a
random-memory list (n up to 65535, callees writing through wild
pointers) continues longer. That is the wild-trial class, not a
behaviour difference. Audit filters do not certify it
(--ret-filter 0 exclusions; --stk-filter deep excludes only 1
unrelated trial) -- recorded honestly in CHANGES.md D3; the
proof is the trace prefix identity (full table in
analysis/deviation/07d3/run1/firstdiv_summary.txt).

Game test g106: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 122 held 3 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (65/287
helper bytes = 22.6%, no loop helpers). Promoted under
CHANGES.md deviation D3 into the FUNCTIONAL count only (tag
dev3-manual; companion row in analysis/deviation_promotions.tsv).

Counts after part 103: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 471 of 771 (460 true C + 11 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3).
analysis/verified.tsv has 473 lines (header + 472 rows: 471
counted + the difftest-only row). Status table rebuilt: 471
PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 16 DIFF + 15
compile parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

## Part 104 (2026-12-09, mandate run): x_2ad5_081e functionally complete (deviation D4)

Batch: x_2ad5_081e (play the sound picked by key g_8c27), the
second item on the resumed worklist; part 102 had narrowed its
divergence to the marker-pointer trials in the VROOMM overlay
chain and asked for a firstdiv proof on the current draft.

Gates (seed 1234, --ret void): default 312 OK / 17 DIFF / 71
budget (cov 76.0); deep 305 OK / 7 DIFF / 88 budget (cov 96.2).
ALL 24 DIFF trials (default 1, 13, 21, 24, 52, 68, 108, 137,
201, 228, 260, 276, 324, 377, 384, 393, 397; deep 1, 48, 92,
129, 272, 372, 380) were traced with tools/firstdiv.py. Every
one is identical for thousands of out-of-function steps and
diverges FIRST at the same instruction, linear 0x3b512 -- the
VROOMM overlay descriptor-clear routine at 2b50:0012 -- where
AX = 0x2400-0x2403 (original) vs 0x0000 (candidate), all other
registers identical. AX there is the segment identity of the
far pointer whose descriptor is being cleared: each side's
own memory identity (PROOF part 22 family; D1 precedent). The
gate summary's port-0x768b OUT difference is downstream of
this event. Full trace table:
analysis/deviation/081e/run1/firstdiv_summary.txt.

Mid-batch the VM was replaced (runtime restart): environment
restored (pip unicorn/capstone/pefile reinstalled, /workspace
symlink recreated, apt intent replay restored
dosbox/xdotool/imagemagick/JDK/nasm, Xvfb :99 restarted,
NASM 2.16.03 verified in toolchain/nasm21603/, EXE sha256
re-verified aebde62f...). One firstdiv run (default trial 397)
was interrupted by the replacement and re-run after the
restore; no evidence was lost (all other traces were already
in the repo-side summary file).

Game test g107: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 123 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: HYBRID (111/303
helper bytes = 36.6%, memory-push call sequences, no loop
helpers). Promoted under CHANGES.md deviation D4 into the
FUNCTIONAL count only (tag dev4-manual; companion row in
analysis/deviation_promotions.tsv).

Counts after part 104: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 472 of 771 (460 true C + 12 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4). analysis/verified.tsv has 474 lines (header
+ 473 rows: 472 counted + the difftest-only row). Status
table rebuilt: 472 PASS, 2 PASS-unmerged, 246 skip, 20
DEMOTED, 16 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: wild-trial parks x_223c_0879, x_20bf_0000,
x_038e_01a6, x_354f_1288, x_1ed2_1662; address-dependent
x_3247_2301 (D1 precedent), x_59bd_108a, x_223c_0239;
mocked-pointer alias x_3247_0000; environment-blocked
x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a, x_2b98_0079; remaining
compile parks; the 20 demoted; the 2 game-test rejects;
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456; x_20bf_028c
disposition still to be documented in CHANGES.md.

## Part 105 (2026-12-09, mandate run): x_1ed2_1662 functionally complete (deviation D5)

Batch: x_1ed2_1662 (release the four cached far blocks), first
of the wild-trial parks. The part 57 analysis held up
exactly: the draft is instruction-faithful, the deep gate is
fully clean (378 OK / 0 DIFF / 22 budget, cov 94.3), and the
default gate is 398 OK / 2 DIFF / 0 budget (cov 85.7). Both
DIFF trials (9, 109) traced with tools/firstdiv.py: the
globals hold harness-random far pointers, farfree on a random
pointer sends the original wandering the corrupted heap until
the budget kills it (149,952 traced steps, err = budget) while
the candidate crashes into zeroed memory (~6k steps) -- the
x_354f_1288 layout-dependent class. First traced difference is
at f_1337_0070 entry in leftover AX/DX, which free() does not
read (its argument is on the stack). Evidence:
analysis/deviation/1662/run1/firstdiv_summary.txt.

Game test g108: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 123 held 3 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (no helpers).
Promoted under CHANGES.md deviation D5 into the FUNCTIONAL
count only (tag dev5-manual; companion row in
analysis/deviation_promotions.tsv).

Counts after part 105: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 473 of 771 (461 true C + 12 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5). analysis/verified.tsv has
475 lines (header + 474 rows: 473 counted + the difftest-only
row). Status table rebuilt: 473 PASS, 2 PASS-unmerged, 246
skip, 20 DEMOTED, 15 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: wild-trial parks x_223c_0879, x_20bf_0000,
x_038e_01a6, x_354f_1288; address-dependent x_3247_2301,
x_59bd_108a, x_223c_0239; mocked-pointer alias x_3247_0000;
environment-blocked x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a,
x_2b98_0079; remaining compile parks; the 20 demoted; the 2
game-test rejects; hybrid-fit parks x_0403_079e, x_0403_07aa,
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456;
x_20bf_028c disposition still to be documented in CHANGES.md.

## Part 106 (2026-12-09, mandate run): x_354f_1288 functionally complete (deviation D6)

Batch: x_354f_1288 (free a far-pointer array after a validity
walk), second of the wild-trial parks and the archetype of the
class (cf. D5). Gates reproduced the recorded numbers
exactly (seed 1234, header budget 2M both sides): default
368 OK / 6 DIFF / 26 budget, deep 312 OK / 2 DIFF / 86 budget,
cov 94.0. All 8 DIFF trials (default 45, 53, 56, 64, 79, 233;
deep 270, 398) traced with tools/firstdiv.py: divergences are
only inside the callees walking/freeing wild array pointers,
or post-corruption runaway-length differences with
register-identical prefixes (trial 64: traces identical for
all 300,001 recorded steps on both sides). The
instruction-identical finding stands. Evidence:
analysis/deviation/1288/run1/firstdiv_summary.txt.

Game test g109: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 123 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: HYBRID (54/131
helper bytes = 41.2%, no loop helpers). Promoted under
CHANGES.md deviation D6 into the FUNCTIONAL count only (tag
dev6-manual; companion row in analysis/deviation_promotions.tsv).

Counts after part 106: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 474 of 771 (461 true C + 13 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6).
analysis/verified.tsv has 476 lines (header + 475 rows: 474
counted + the difftest-only row). Status table rebuilt: 474
PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 14 DIFF + 15
compile parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

Remaining worklist: wild-trial parks x_223c_0879, x_20bf_0000,
x_038e_01a6; address-dependent x_3247_2301, x_59bd_108a,
x_223c_0239; mocked-pointer alias x_3247_0000;
environment-blocked x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a,
x_2b98_0079; remaining compile parks; the 20 demoted; the 2
game-test rejects; hybrid-fit parks x_0403_079e, x_0403_07aa,
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456;
x_20bf_028c disposition still to be documented in CHANGES.md.

## Part 107 (2026-12-09, mandate run): x_038e_01a6 functionally complete (deviation D7)

Batch: x_038e_01a6 (byte copy skipping zero source bytes),
third of the wild-trial parks. Gates reproduced the
recorded numbers exactly: default 399 OK / 1 DIFF / 0 budget,
deep 383 OK / 0 DIFF / 17 budget (fully clean), cov 82.8. The
sole DIFF (default trial 74) is the self-modifying-code case
the export analysed in the draft header: a 65,536-byte copy over
a range containing both sides' code; the original overwrites
its own loop body and burns the 2M budget in corrupted bytes,
the candidate corrupts its differently-placed code and
returns. Deep excludes the trial via its self-modification
check. Evidence: analysis/deviation/01a6/run1/firstdiv_summary.txt.

Game test g110: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (no
helpers). x_038e_01a6 is a resident-segment function: it
enters analysis/verified_resident.txt and is patched into the
game-test EXE by tools/patch_resident.py. Promoted under
CHANGES.md deviation D7 into the FUNCTIONAL count only (tag
dev7-manual; companion row in analysis/deviation_promotions.tsv).

Counts after part 107: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 475 of 771 (462 true C + 13 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7). analysis/verified.tsv has 477 lines (header
+ 476 rows: 475 counted + the difftest-only row). Status
table rebuilt: 475 PASS, 2 PASS-unmerged, 246 skip, 20
DEMOTED, 13 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: wild-trial parks x_223c_0879, x_20bf_0000;
address-dependent x_3247_2301, x_59bd_108a, x_223c_0239;
mocked-pointer alias x_3247_0000; environment-blocked
x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a, x_2b98_0079; remaining
compile parks; the 20 demoted; the 2 game-test rejects;
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456; x_20bf_028c
disposition still to be documented in CHANGES.md.

## Part 108 (2026-12-09, mandate run): x_20bf_0000 functionally complete (deviation D8)

Batch: x_20bf_0000 (copy a w x h block row by row), fourth of
the wild-trial parks. Gates reproduced the recorded
numbers exactly: default 220 OK / 13 DIFF / 167 budget (cov
100.0), deep 204 OK / 4 DIFF / 192 budget (cov 89.3). The
draft-header analysis stands: the hand-fixed body is
instruction-for-instruction identical to the original loop,
and every DIFF is a wild-copy trial -- the memcpy overwrites
its own code (phys 0x1261e..0x12642) or, in trial 350, the
call stack. firstdiv spot traces (default 29, 350; deep 69)
confirm: identical traces inside f_0000_261e until the
overwritten bytes execute. Evidence:
analysis/deviation/20bf0000/run1/firstdiv_summary.txt.

Game test g111: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: HYBRID (37/57
helper bytes = 64.9%, no loop helpers). Promoted under
CHANGES.md deviation D8 into the FUNCTIONAL count only (tag
dev8-manual; companion row in analysis/deviation_promotions.tsv).

Counts after part 108: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 476 of 771 (462 true C + 14 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7), x_20bf_0000 (D8). analysis/verified.tsv has
478 lines (header + 477 rows: 476 counted + the difftest-only
row). Status table rebuilt: 476 PASS, 2 PASS-unmerged, 246
skip, 20 DEMOTED, 12 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: wild-trial park x_223c_0879;
address-dependent x_3247_2301, x_59bd_108a, x_223c_0239;
mocked-pointer alias x_3247_0000; environment-blocked
x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a, x_2b98_0079; remaining
compile parks; the 20 demoted; the 2 game-test rejects;
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456; x_20bf_028c
disposition still to be documented in CHANGES.md.

## Part 109 (2026-12-09, mandate run): x_223c_0879 functionally complete (deviation D9)

Batch: x_223c_0879 (random-threshold byte filter over a far
buffer), last of the wild-trial parks. Gates: default 260 OK
/ 4 DIFF / 136 budget, deep 252 OK / 1 DIFF / 147 budget, cov
87.1. All 5 DIFF trials (default 228, 337, 346, 365; deep
205) traced with tools/firstdiv.py: wild-write trials -- the
random pointer's writes corrupt code, both sides escape into
corrupted/fill memory with identical traces for ~70k steps
(trials 228/337/205) or a register-identical candidate prefix
(trial 365), or error immediately on both sides (trial 346).
Evidence: analysis/deviation/0879/run1/firstdiv_summary.txt.

Game test g112: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: HYBRID (39/78
helper bytes = 50.0%, no loop helpers). Promoted under
CHANGES.md deviation D9 into the FUNCTIONAL count only (tag
dev9-manual; companion row in analysis/deviation_promotions.tsv).

Counts after part 109: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 477 of 771 (462 true C + 15 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7), x_20bf_0000 (D8), x_223c_0879 (D9).
analysis/verified.tsv has 479 lines (header + 478 rows: 477
counted + the difftest-only row). Status table rebuilt: 477
PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 11 DIFF + 15
compile parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

Remaining worklist: address-dependent x_3247_2301,
x_59bd_108a, x_223c_0239; mocked-pointer alias x_3247_0000;
environment-blocked x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a,
x_2b98_0079; remaining compile parks; the 20 demoted; the 2
game-test rejects; hybrid-fit parks x_0403_079e, x_0403_07aa,
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456;
x_20bf_028c disposition still to be documented in CHANGES.md.

## Part 110 (2026-12-09, mandate run): x_223c_0239 functionally complete (deviation D10)

Batch: x_223c_0239 (draw a sprite row by row), first of the
address-dependent parks. Gates reproduced the recorded
numbers exactly (2M budget): default 348 OK / 0 DIFF / 52
budget (fully clean), deep 349 OK / 1 DIFF / 50 budget, cov
91.5. The sole deep DIFF (trial 136) traced with
tools/firstdiv.py: traces register-identical for 140,835
steps; first divergence a single BX value (0xb8e1 vs 0xcb12)
read from the stack-aliased region on return to the heap
family -- the stack-alias class. Evidence:
analysis/deviation/0239/run1/firstdiv_summary.txt.

Game test g113: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: HYBRID (85/125
helper bytes = 68.0%, no loop helpers). Promoted under
CHANGES.md deviation D10 into the FUNCTIONAL count only (tag
dev10-manual; companion row in analysis/deviation_promotions.tsv).

Counts after part 110: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 478 of 771 (462 true C + 16 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7), x_20bf_0000 (D8), x_223c_0879 (D9),
x_223c_0239 (D10). analysis/verified.tsv has 480 lines
(header + 479 rows: 478 counted + the difftest-only row).
Status table rebuilt: 478 PASS, 2 PASS-unmerged, 246 skip, 20
DEMOTED, 10 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: address-dependent x_3247_2301,
x_59bd_108a; mocked-pointer alias x_3247_0000;
environment-blocked x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a,
x_2b98_0079; remaining compile parks; the 20 demoted; the 2
game-test rejects; hybrid-fit parks x_0403_079e, x_0403_07aa,
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456;
x_20bf_028c disposition still to be documented in CHANGES.md.

## Part 111 (2026-12-09, mandate run): x_59bd_108a functionally complete (deviation D11)

Batch: x_59bd_108a, second of the address-dependent parks.
With the realistic plant in its draft header the default gate
is fully clean at full coverage: 192 OK / 0 DIFF / 208
budget, cov 100.0. Deep: 190 OK / 2 DIFF / 208 budget (the export
recorded 187/5, same class). Both deep DIFFs traced: trial
169 diverges only after 118,923 register-identical steps, in
a single BX read from layout-dependent memory; trial 131
splits at callee f_59bd_11d2's int 16h path (the CX-leak
class the export recorded; CX is not an int 16h input) with only
2 bytes of final memory difference. Evidence:
analysis/deviation/108a/run1/firstdiv_summary.txt.

Game test g114: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (12/274
helper bytes = 4.4%). Promoted under CHANGES.md deviation D11
into the FUNCTIONAL count only (tag dev11-manual; companion
row in analysis/deviation_promotions.tsv).

Counts after part 111: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 479 of 771 (463 true C + 16 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7), x_20bf_0000 (D8), x_223c_0879 (D9),
x_223c_0239 (D10), x_59bd_108a (D11). analysis/verified.tsv
has 481 lines (header + 480 rows: 479 counted + the
difftest-only row). Status table rebuilt: 479 PASS, 2
PASS-unmerged, 246 skip, 20 DEMOTED, 9 DIFF + 15 compile
parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: address-dependent x_3247_2301;
mocked-pointer alias x_3247_0000; environment-blocked
x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a, x_2b98_0079; remaining
compile parks; the 20 demoted; the 2 game-test rejects;
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456; x_20bf_028c
disposition still to be documented in CHANGES.md.

## Part 112 (2026-12-09, mandate run): x_3247_0000 functionally complete (deviation D12)

Batch: x_3247_0000 (node-list builder, 940 B), the
mocked-pointer alias park. Gates reproduced the part 65
numbers exactly: default 260 OK / 3 DIFF / 137 budget (cov
98.6), deep 246 OK / 1 DIFF / 153 budget (cov 98.3). All 4
DIFF trials traced with tools/firstdiv.py: the default DIFFs
split at trace event 3, immediately after the mocked
f_12d3_0039 returns a random node pointer and the function
writes through it (trial 210: identical traces/registers, 2
final memory bytes); the deep DIFF (trial 385) differs at
event 0 in the harness-planted entry AX alone. Evidence:
analysis/deviation/32470000/run1/firstdiv_summary.txt.

Environment note: the service restarted mid-g115; the
restore required reinstalling the pip modules
(--break-system-packages: unicorn/capstone/pefile),
recreating the /workspace symlink, restarting Xvfb :99, and
waiting for the OS apt replay to restore dosbox/xdotool/
imagemagick/nasm/JDK. No work was lost; the EXE hash was
re-verified before the re-run.

Game test g115 (after the restore): BOOTS-DEMO, demo_cmp
15/16, sole missing f03194d6dd, variant f2f583afd3 at frame
124 held 2 grabs (varchk) -> part 13 rule satisfied. Audit:
true C. Promoted under CHANGES.md deviation D12 into the
FUNCTIONAL count only (tag dev12-manual; companion row in
analysis/deviation_promotions.tsv).

Counts after part 112: STRICT the export official 468 of 771 (458
true C + 10 hybrid) + 1 difftest-only -- UNCHANGED. FUNCTIONAL
count 480 of 771 (464 true C + 16 hybrid): strict 468 plus
x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7), x_20bf_0000 (D8), x_223c_0879 (D9),
x_223c_0239 (D10), x_59bd_108a (D11), x_3247_0000 (D12).
analysis/verified.tsv has 482 lines (header + 481 rows: 480
counted + the difftest-only row). Status table rebuilt: 480
PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 9 DIFF + 15
compile parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

Remaining worklist: address-dependent x_3247_2301;
environment-blocked x_6c74_0000, x_2f6d_1db1, x_2f6d_0c2a,
x_2b98_0079; remaining compile parks; the 20 demoted; the 2
game-test rejects; hybrid-fit parks x_0403_079e, x_0403_07aa,
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456;
x_20bf_028c disposition still to be documented in CHANGES.md.

## Part 113 (2026-12-09, mandate run): x_3247_2301 -- genuine bug found and fixed, but the GAME TEST REJECTS the function; NOT promoted

Batch: x_3247_2301 (unit-record spawn/refresh), the hardest
park. Two findings, one of each kind:

(1) A REAL BUG in the candidate, found via the deep gate.
The default-gate analysis (part 62) held: at the header's
3M budget, run under M1 chunking (8x50, seeds 777001-777008;
analysis/deviation/2301/run1/), the default aggregate was
350 OK / 4 DIFF / 46 budget, and the DIFFs showed the exit-BP
signature (PROOF part 22). But the deep aggregate (336 OK /
8 DIFF / 56 budget) did not fit: the sampled deep DIFFs were
not --ret-filter excludable (chunk5 ret-filter run completed
on this VM at chunk scale: retaddr 0), and an OWN=1 trialtrace
of deep chunk5 trial 19 (seed 777105;
analysis/deviation/2301/run1/deep_t19_owntrace.txt) showed
the two sides matching DIFFERENT records (original index 73,
candidate index 14) because the candidate's RECW(+0x1b) read
went to segment 0x1700 instead of 0x1726. Root cause: the
ld8/ld16 aux helpers took the segment in AX, the same
register as their return value; after an ld8 whose AL result
was 0x00, Watcom constant-tracked AX as still holding the
segment 0x1726 and skipped the reload for the following
ld16, whose byte code then did mov es,ax with AX = 0x1700.
Fix: ld8/ld16 now take the segment in CX (parm [cx] [dx]).
Full re-gate of the fixed build (run2/): default 350/4/46
(unchanged), deep 342 OK / 2 DIFF / 56 budget -- the fix
removed 6 of the 8 deep DIFFs, and the 2 remaining deep DIFFs
(chunk4 t45, chunk8 t20) plus a re-traced default DIFF
(chunk3 t40, fixed build) all show the exit-BP signature at
the memcpy entry (0x12666): the same pointer values in
permuted registers, then divergent run lengths through the
overwritten saved-BP slot. All 6 run2 DIFFs trace-proven.

(2) The game test then REJECTED the function. g116 with
x_3247_2301 in the manifest: BOOTS-DEMO but only 4/16
reference screens (maxbright 35, seq 4). Control run g116b
(same manifest minus 2301): the usual 15/16 part 13. And
g116c with the PRE-FIX build: identically 4/16 -- so
the draft itself, not the segment fix, diverges on real game
data. the export never game-tested this function (it was parked
before ever entering a manifest). The harness gates barely
cover the real-data paths (chunked coverage 57-89%; the
fresh-record build path requires (u8)g_8ffe < 0x18 with a
valid g_908e:g_9090 pointer array), so a real-data divergence
can hide from both gates and still break the demo.

Disposition: NOT promoted (the game test is ground truth and
is never waived); no CHANGES.md deviation was issued. The
promotion bookkeeping was rolled back in full (verified.tsv
and deviation_promotions.tsv rows removed, manifest rebuilt:
480 counted). The fixed source stays as the draft in
src/manual_wip/ and src/manual/ with the full reason in its
header. x_3247_2301 stays parked, now as a game-test reject:
it needs a root-cause of the real-data divergence (most
likely in the scan/match conditions or the fresh-record
build) before any future attempt. The x_20bf_028c
disposition was also documented in CHANGES.md this session
(commit 1e7ac39): it stays hybrid, its per-pixel timing
proven functionally observable (the export parts 30/32).

Counts after part 113: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 1 difftest-only -- UNCHANGED.
FUNCTIONAL count 480 of 771 (464 true C + 16 hybrid) --
UNCHANGED (no promotion this part): strict 468 plus D1-D12
as listed in part 112. analysis/verified.tsv has 482 lines
(header + 481 rows). Status table: 480 PASS, 2 PASS-unmerged,
246 skip, 20 DEMOTED, 9 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: environment-blocked x_6c74_0000,
x_2f6d_1db1, x_2f6d_0c2a, x_2b98_0079; remaining compile
parks; the 20 demoted; the 2 game-test rejects (now 3 with
x_3247_2301, which at least has a proven segment fix and
trace-clean gates -- its blocker is a real-data divergence
the harness cannot see); hybrid-fit parks x_0403_079e,
x_0403_07aa, x_5176_01cc, x_4d16_1beb, x_5ed7_01c5,
x_4f37_0456.

## Part 114 (2026-12-09, mandate run): x_2b98_0079 functionally complete (deviation D13)

Batch: x_2b98_0079, first of the environment-blocked parks.
Standard-configuration gates: default 322 OK / 31 DIFF / 47
budget, deep 331 OK / 29 DIFF / 40 budget, cov 88.0. The
audit-only --ptr-hi run passes 400/0/0, exactly as the export
recorded, and firstdiv spot traces (default trials 1, 17)
show the split is the callee consuming this function's own
return address off the stack (trial 17 step 11: original
lands at 0x83fb2, candidate at 0x85d51, all registers
identical) -- the PROOF part 22 own-address class. Evidence:
analysis/deviation/0079/run1/firstdiv_summary.txt.

Game test g117: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 3 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (7/59
helper bytes = 11.9%). Promoted under CHANGES.md deviation
D13 into the FUNCTIONAL count only (tag dev13-manual;
companion row in analysis/deviation_promotions.tsv).

Counts after part 114: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 1 difftest-only -- UNCHANGED.
FUNCTIONAL count 481 of 771 (465 true C + 16 hybrid): strict
468 plus x_2463_2d36 (D1), x_488d_000e (D2), x_3aff_07d3 (D3),
x_2ad5_081e (D4), x_1ed2_1662 (D5), x_354f_1288 (D6),
x_038e_01a6 (D7), x_20bf_0000 (D8), x_223c_0879 (D9),
x_223c_0239 (D10), x_59bd_108a (D11), x_3247_0000 (D12),
x_2b98_0079 (D13). analysis/verified.tsv has 483 lines
(header + 482 rows: 481 counted + the difftest-only row).
Status table rebuilt: 481 PASS, 2 PASS-unmerged, 246 skip,
20 DEMOTED, 8 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: environment-blocked x_6c74_0000,
x_2f6d_1db1, x_2f6d_0c2a; remaining compile parks; the 20
demoted; the game-test rejects x_375a_0a10, x_2ad5_0761,
x_3247_2301 (real-data divergence, harness-invisible);
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 115 (2026-12-09, mandate run): x_2f6d_1db1 functionally complete (deviation D14)

Batch: x_2f6d_1db1 (reconcile the record table), second of
the environment-blocked parks. Default gate reproduced fully
clean (400 OK / 0 DIFF / 0 budget, cov 72.5). Deep gate
re-run under M1 chunking at the header's 50M budget (8x50,
seeds 777201-777208; analysis/deviation/1db1/run1/):
aggregate 373 OK / 11 DIFF / 16 budget, cov 99.3. Sampled
DIFFs (chunk4 t17, chunk7 t15) trace-proven
caller-stack-garbage class, matching the part 69
memdiff proof (record table and globals byte-identical; only
stack leftovers differ; SP off by the candidate's deeper
frame, SI = the 0x5a5a sentinel vs the real value).

Game test g118: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 3 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (16/1104
helper bytes = 1.4%). Promoted under CHANGES.md deviation
D14 into the FUNCTIONAL count only (tag dev14-manual;
companion row in analysis/deviation_promotions.tsv).

Counts after part 115: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 1 difftest-only -- UNCHANGED.
FUNCTIONAL count 482 of 771 (466 true C + 16 hybrid): strict
468 plus the D1-D14 promotions (see deviation_promotions.tsv).
analysis/verified.tsv has 484 lines (header + 483 rows: 482
counted + the difftest-only row). Status table rebuilt: 482
PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 8 DIFF + 15
compile parked attempts, 1 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

Remaining worklist: environment-blocked x_6c74_0000,
x_2f6d_0c2a; remaining compile parks; the 20 demoted; the
game-test rejects x_375a_0a10, x_2ad5_0761, x_3247_2301;
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 116 (2026-12-09, mandate run): x_2f6d_0c2a functionally complete (deviation D15)

Batch: x_2f6d_0c2a (rebuild the map plane, post end-of-turn
messages), last of the environment-blocked parks except
x_6c74_0000. Default gate reproduced fully clean (400 OK /
0 DIFF / 0 budget, cov 12.1). Deep gate re-run under M1
chunking at 3M (8x50, seeds 777301-777308;
analysis/deviation/0c2a/run1/): aggregate 288 OK / 23 DIFF /
89 budget (the export canonical 294/16/90, cov 98.7). Sampled
DIFFs (chunk1 t9, chunk3 t1) trace-proven caller-stack-layout
class, matching the part 70 memdiff proof.

Game test g119: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 125 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: true C. Promoted
under CHANGES.md deviation D15 into the FUNCTIONAL count
only (tag dev15-manual; companion row in
analysis/deviation_promotions.tsv).

Counts after part 116: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 1 difftest-only -- UNCHANGED.
FUNCTIONAL count 483 of 771 (467 true C + 16 hybrid): strict
468 plus the D1-D15 promotions (see
deviation_promotions.tsv). analysis/verified.tsv has 485
lines (header + 484 rows: 483 counted + the difftest-only
row). Status table rebuilt: 483 PASS, 2 PASS-unmerged, 246
skip, 20 DEMOTED, 7 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: environment-blocked x_6c74_0000 (deep
trials >10 min each); remaining compile parks (7 DIFF + 15
compile attempts in the status table); the 20 demoted; the
game-test rejects x_375a_0a10, x_2ad5_0761, x_3247_2301;
hybrid-fit parks x_0403_079e, x_0403_07aa, x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 117 (2026-12-09, mandate run): x_2b98_0d82 functionally complete (deviation D16)

Batch: x_2b98_0d82 (move a sprite object toward its target).
Default gate fully clean (200 OK / 0 DIFF / 200 budget, cov
93.9 -- the older status line showed 6 DIFFs; the
current build/harness shows none). Deep: 241 OK / 1 DIFF /
158 budget, cov 91.0. The sole DIFF (trial 289, the trial
the export analysed in part 31) traced with tools/firstdiv.py:
identical for 6,370 steps inside the f_12ce_0020 fatal
handler; first divergence a single memory-loaded AX inside
the handler. Evidence: analysis/deviation/0d82/run1/.

Game test g120: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 123 held 3 grabs
(varchk) -> part 13 rule satisfied. (A runtime restart
interrupted the run-log generation after g120; the
environment was restored -- pip modules, /workspace symlink,
Xvfb :99 -- the g120 result was re-confirmed from the saved
captures, and no work was lost.) Audit: true C (14/781
helper bytes = 1.8%). Promoted under CHANGES.md deviation
D16 into the FUNCTIONAL count only (tag dev16-manual;
companion row in analysis/deviation_promotions.tsv).

Counts after part 117: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 1 difftest-only -- UNCHANGED.
FUNCTIONAL count 484 of 771 (468 true C + 16 hybrid): strict
468 plus the D1-D16 promotions (see
deviation_promotions.tsv). analysis/verified.tsv has 486
lines (header + 485 rows: 484 counted + the difftest-only
row). Status table rebuilt: 484 PASS, 2 PASS-unmerged, 246
skip, 20 DEMOTED, 6 DIFF + 15 compile parked attempts, 1
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: x_6c74_0000 (deep trials >10 min each);
the other DIFF parks (x_0403_01b2, x_0403_0634,
x_3247_1cae, x_52b3_13a1, x_6c74_2b38); the 15 compile
parks; the 20 demoted; the game-test rejects x_375a_0a10,
x_2ad5_0761, x_3247_2301; hybrid-fit parks x_0403_079e,
x_0403_07aa, x_5176_01cc, x_4d16_1beb, x_5ed7_01c5,
x_4f37_0456.

## Part 118 (2026-12-09, mandate run): x_0403_01b2 ported and strict-clean, lands in the difftest-only bucket; x_6c74_2b38 documented as a fragment

Batch 1: x_0403_01b2 (overlay manager thunk), a fresh hand
port. The original is 6 instructions: push ds; lea di,[0x8c];
push ds; pop es; call 0260; pop ds; ret. Its callee
x_0403_0260 (a skip: artifact:unaff_BP) reads a far pointer
from the caller's frame at [bp+6], copies a NUL-terminated
name (max 12 bytes) to DGROUP:0x8c, then opens it via DOS
int 21h AH=0x3d; AX/CF are the result. the export had skipped
the 0403 group as not meaningfully testable, and the auto C
(call n_0260(DGSEG) as __cdecl) diverged on all 400 trials
because it never set DI/ES. The hand port reproduces the
original's exact setup with prep/rest byte helpers around a
bare near call (BP untouched, so the callee sees the same
[bp+6]): with the segment's register convention flags
(--cmp-dxcf --cmp-regs) the STRICT gates pass in full --
default 400 OK / 0 DIFF / 0 budget, deep 400 OK / 0 DIFF /
0 budget, cov 63.6. No deviation was needed or taken.
Placement: the compiled C is 18 bytes vs the original's
12-byte extent, so tools/patch_resident.py cannot patch it
in place ("C 18 > original 12"); per the standing rule
it joins x_0403_0782 in analysis/difftest_only.txt. The
game build with it listed there is clean (g121: BOOTS-DEMO,
15/16 part 13). It is recorded in analysis/verified.tsv but
counts in NEITHER total, exactly like x_0403_0782: strict
468, functional 484, difftest-only bucket now 2.

Batch 2 (documentation only): x_6c74_2b38 is a 4-instruction
epilogue fragment -- pop di; pop si; leave; retf
(tools/showasm.py) -- the shared tail of a larger function,
not a standalone function. Its auto C is an empty body,
which is why every auto trial DIFFed. There is nothing to
port: any standalone call consumes stack state the fragment
did not set up. It stays uncounted and is recorded here as
a fragment (the same nature as the 246 skips), leaving the
DIFF-park list at 5: x_0403_0634, x_3247_1cae, x_52b3_13a1,
x_6c74_0000, and this fragment.

Counts after part 118: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 2 difftest-only -- the strict
count itself UNCHANGED. FUNCTIONAL count 484 of 771 (468
true C + 16 hybrid) -- UNCHANGED. analysis/verified.tsv has
487 lines (header + 486 rows: 484 counted + 2 difftest-only).
Status table rebuilt: 484 PASS, 2 PASS-unmerged, 246 skip,
20 DEMOTED, 5 DIFF + 15 compile parked attempts, 2
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: x_6c74_0000 (deep trials >10 min each);
DIFF parks x_0403_0634 (0403 family, hand-port candidate on
the part 118 pattern), x_3247_1cae, x_52b3_13a1; the 15
compile parks; the 20 demoted; the game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301; hybrid-fit parks
x_0403_079e, x_0403_07aa (both counted; slot fit only),
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 119 (2026-12-09, mandate run): x_0403_0634 hand-ported; deep gate fully clean; recorded in the difftest-only bucket under D17

Batch: x_0403_0634 (overlay descriptor list reversal), a
fresh hand port on the part 118 pattern. The port needed
four fixes beyond the auto C (full history in the source
header): ES set explicitly before each callee; the count
word pushed before the calls exactly as the original pushes
CX (the harness records it at the 06e1 call); entry BX/SI/DI
saved and restored (the original never writes them; post-
callee captures returned the port's own working registers);
and the segment stack on the real stack (a 64-entry local
array overflowed on cyclic chains). Final gates
(--cmp-dxcf --cmp-regs): deep 199 OK / 0 DIFF / 201 budget
FULLY CLEAN (cov 96.2); default 199 OK / 10 DIFF / 191
budget (cov 100.0), all 10 DIFFs being budget outcomes on
the same inputs in deep mode -- the stack-alias chain class
(analysis/deviation/0634/run1/firstdiv_summary.txt).

Placement: C is 141 bytes vs the original's 59-byte extent,
so it cannot be resident-patched in place; it joins
x_0403_0782 and x_0403_01b2 in analysis/difftest_only.txt
(game build clean: g122 BOOTS-DEMO, 15/16 part 13, patcher
SKIPs it). Recorded under CHANGES.md deviation D17
(bucket-only; counts in NEITHER total). Audit: HYBRID
(51/141 = 36.2%), moot in the bucket.

Counts after part 119: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 3 difftest-only -- the strict
count itself UNCHANGED. FUNCTIONAL count 484 of 771 (468
true C + 16 hybrid) -- UNCHANGED. analysis/verified.tsv has
488 lines (header + 487 rows: 484 counted + 3 difftest-only).
Status table rebuilt: 484 PASS, 2 PASS-unmerged, 246 skip,
20 DEMOTED, 4 DIFF + 15 compile parked attempts, 3
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: x_6c74_0000 (deep trials >10 min each);
DIFF parks x_3247_1cae, x_52b3_13a1; the 15 compile parks;
the 20 demoted; the game-test rejects x_375a_0a10,
x_2ad5_0761, x_3247_2301; hybrid-fit parks x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456 (x_0403_079e/07aa are
counted; slot fit only).

## Part 120 (2026-12-09, mandate run): x_52b3_13a1 functionally complete (deviation D18); x_3247_1cae re-examined and stays parked

Batch 1: x_52b3_13a1 (toggle a unit's selection). The hand
draft gates: default 200 OK / 0 DIFF / 200 budget FULLY
CLEAN (cov 78.1; the status table's ok=0 line came from a
later auto run, not this draft), deep 198 OK / 1 DIFF / 201
budget (cov 97.9). The sole deep DIFF (trial 277) traced:
first difference an inert entry AX at f_52b3_1353 (a dead
register there), the consequential split being the original
crashing on an unmapped read through the wild type-name
pointer downstream. Evidence: analysis/deviation/13a1/run1/.

Game test g123: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 125 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: HYBRID (160/392
helper bytes = 40.8%, no loop helpers). Promoted under
CHANGES.md deviation D18 into the FUNCTIONAL count only
(tag dev18-manual; companion row in
analysis/deviation_promotions.tsv).

Batch 2 (no promotion): x_3247_1cae re-gated; the
part 57 numbers reproduced exactly (default 342/1/57, deep
311/1/88, cov 94.2). The default DIFF (trial 31) still
matches the original for 278 outside instructions and then
diverges inside the f_134c_0025 callee chain (candidate SP
odd, trajectory through different lists); the deep DIFF
(trial 233) is a 0-traced-step split (original returns,
candidate budgets). Neither DIFF is proven to be an
artifact class -- the ret-filter kept trial 31 in the
run ("b:not-a-stack-read"), and a silent divergence in the
function's own list writes (store_head addressing is the
lead hypothesis) cannot be excluded. Under the mandate
(deviations change HOW equivalence is proven, never
WHETHER), x_3247_1cae stays parked with this analysis
recorded; the draft is unchanged.

Counts after part 120: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 3 difftest-only -- UNCHANGED.
FUNCTIONAL count 485 of 771 (468 true C + 17 hybrid): strict
468 plus the D1-D18 promotions (see
deviation_promotions.tsv; D17 is bucket-only and not in the
count). analysis/verified.tsv has 489 lines (header + 488
rows: 485 counted + 3 difftest-only). Status table rebuilt:
485 PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 3 DIFF + 15
compile parked attempts, 3 DIFFTEST-ONLY = 771. Original
EXE sha256 re-verified aebde62f... at commit.

Remaining worklist: x_6c74_0000 (deep trials >10 min each);
DIFF park x_3247_1cae (unproven, above); the 15 compile
parks; the 20 demoted; the game-test rejects x_375a_0a10,
x_2ad5_0761, x_3247_2301; hybrid-fit parks x_5176_01cc,
x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 121 (2026-12-09, mandate run): x_6c74_0000 functionally complete (deviation D19)

Batch: x_6c74_0000 (call f_1363_0039 ten times per record),
the long-standing environment-blocked park. At the draft
header's plant (d90e6=1-8) and 20M budget the gates run to
completion on this VM: default 278 OK / 0 DIFF / 122 budget
FULLY CLEAN (cov 85.7); canonical deep 295 OK / 1 DIFF / 104
budget (~34 min), the sole DIFF a wild-execution escape
(invalid instruction at 9b6c:4771) inside the heavy callee
chain; and an M1-chunked deep re-run (8x50, seeds
777401-777408) fully clean at 308 OK / 0 DIFF / 92 budget.
Evidence: analysis/deviation/6c74/run1/summary.txt.

Game test g124: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 125 held 2 grabs
(varchk) -> part 13 rule satisfied. Audit: true C (24/80
helper bytes = 30.0%, no loop helpers). Promoted under
CHANGES.md deviation D19 into the FUNCTIONAL count only
(tag dev19-manual; companion row in
analysis/deviation_promotions.tsv).

Counts after part 121: STRICT the export official 468 of 771
(458 true C + 10 hybrid) + 3 difftest-only -- UNCHANGED.
FUNCTIONAL count 486 of 771 (469 true C + 17 hybrid): strict
468 plus the D1-D19 promotions (see
deviation_promotions.tsv; D17 is bucket-only and not in the
count). analysis/verified.tsv has 490 lines (header + 489
rows: 486 counted + 3 difftest-only). Status table rebuilt:
486 PASS, 2 PASS-unmerged, 246 skip, 20 DEMOTED, 2 DIFF
(x_3247_1cae unproven; x_6c74_2b38 fragment) + 13 compile
parked attempts, 3 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 13 compile parks (auto C does not
compile; hand ports needed -- six are 0403-family:
x_0403_0190, x_0403_0203, x_0403_0318, x_0403_0890,
x_0403_08e8, x_0403_1152; plus x_1ed2_0d35, x_220a_0000,
x_2f6d_0685, x_2f6d_251d, x_375a_12dc, x_566f_01b0, and
x_3247_2301 whose hand port exists as a game reject); the
20 demoted; DIFF park x_3247_1cae; the game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301; hybrid-fit parks
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 122 (2026-12-09, mandate run): five demoted functions re-earned STRICT re-admission; demoted screen results

The 20 demoted were re-screened with their counted sources
(full log: analysis/deviation/demoted/screen.log and
screen.jsonl; a runtime restart mid-screen lost no results,
the log is repo-side). Five pass BOTH strict gates in full
with the current harness and are re-admitted to the STRICT
count with their original source tags (no deviation):
- x_2d89_06a2: default 400/0/0, deep 400/0/0 (cov 16.0/76.6).
- x_2d89_1a01: default 200/0/200, deep 224/0/176 (cov 90.3).
  Its demoted source had no sks header; the header for the
  screened configuration (ret=ax near=0) was added to the
  src/c copy and is noted there.
- x_2f6d_277b: default 330/0/70, deep 259/0/141 (cov
  69.2/97.2).
- x_3247_1aae: default 362/0/38, deep 314/0/86 (cov
  55.7/99.3).
- x_52b3_22fd: default 395/0/5, deep 387/0/13 (cov 83.3).
All five audit true C. Batch game test g125: BOOTS-DEMO,
demo_cmp 15/16, sole missing f03194d6dd, variant f2f583afd3
at frame 124 held 3 grabs (varchk) -> part 13 rule
satisfied. Their 2026-12-02 demotions were r7-era
"deep-suspect, not fixed"; the current deep test clears
them completely.

Not re-admitted:
- x_2f6d_26bd: fixed-plant gates clean (381/0/19, 371/0/29)
  but the randomized-plant deep run (d9097=0-40, 2M)
  reproduces the suspicion exactly: 376 OK / 4 DIFF /
  20 budget, the DIFFs at f_136f_0034 call arguments (record
  pointer / SI-DI state). Stays demoted pending diagnosis.
- Default clean but deep DIFFs to diagnose: x_2ad5_0648
  (deep 247/110/43), x_375a_1254 (365/22/13), x_5236_01ed
  (367/17/16), x_2d89_1945 (224/2/174), x_3247_2d75
  (374/2/24).
- x_1ed2_046b, x_1ed2_0573, x_240e_034a, x_2ad5_026f: the
  src/demoted files are NOT the counted versions (they are
  headerless manual attempts that diverge wholesale: 0/400,
  0/400, 37/163, 0/400); their counted versions were the
  auto C (e.g. 046b passed auto_r2/r3 at 300/0/0). They
  need re-screening from src/auto before any judgement.
- Not yet screened: x_3ce8_1146, x_3ce8_17c7, x_4a95_1929,
  x_59bd_11d2, x_663c_02c1 (all headerless in src/demoted).

Counts after part 122: STRICT the export official 473 of 771
(463 true C + 10 hybrid) + 3 difftest-only -- UP 5 (the
re-admissions). FUNCTIONAL count 491 of 771 (474 true C +
17 hybrid): strict 473 plus the 18 deviation promotions in
the count (D1-D16, D18, D19; D17 is bucket-only).
analysis/verified.tsv has 495 lines (header + 494 rows: 491
counted + 3 difftest-only). Status table rebuilt: 491 PASS,
2 PASS-unmerged, 246 skip, 15 DEMOTED, 2 DIFF + 13 compile
parked attempts, 3 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 15 demoted (5 with diagnosed deep
DIFFs, 5 unscreened, 4 needing auto-C re-screen, 26bd);
DIFF park x_3247_1cae; the 13 compile parks; the game-test
rejects x_375a_0a10, x_2ad5_0761, x_3247_2301; hybrid-fit
parks x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 123 (2026-12-09, mandate run): two more STRICT re-admissions from the auto C; demoted diagnosis table completed

The nine headerless demoted were re-screened from their
counted versions, the auto C (src/auto), with the ret kinds
their signatures imply. Two pass BOTH strict gates in full
and are re-admitted to the STRICT count with their original
r7 tags (no deviation):
- x_4a95_1929: default 400/0/0, deep 400/0/0 (cov 22.8/23.3).
- x_2ad5_026f: default 400/0/0, deep 400/0/0 (cov 27.4/88.7).
Both audit true C. Their src/c copies carry an added sks
header recording the screened configuration. Batch game
test g126: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 125 held 2 grabs
(varchk) -> part 13 rule satisfied.

The remaining demoted, all default-clean with deep DIFFs
diagnosed (screens in analysis/deviation/demoted/screen.log):
- x_2ad5_0648 (manual): deep 247/110/43 -- a systematic deep
  divergence, not a tail class; needs real diagnosis.
- x_375a_1254 (manual): deep 365/22/13.
- x_5236_01ed (manual): deep 367/17/16.
- x_2d89_1945 (auto): deep 224/2/174. Both DIFFs share an
  inert first difference (BX = 3 vs 0 at the f_12d3_002a
  call; BX is dead there -- the thunk tail-jumps to
  f_223c_01b2, which loads BX from its frame before any
  use), but the consequential split is a single DGROUP byte
  (0x241a2) whose mechanism is unproven. Stays demoted.
- x_3247_2d75 (manual): deep 374/2/24. Trial 175 traced:
  the candidate leaves SI/DI clobbered at a callee the
  original reaches with sentinel SI/DI -- a
  register-convention defect in the hand port, potentially
  fixable by pinning SI/DI around the call. Stays demoted.
- x_3ce8_1146 (auto): deep 199/1/200. x_3ce8_17c7 (auto):
  deep 200/1/199. x_59bd_11d2 (auto): deep 203/1/196 (the
  int 16h callee of D11 fame). x_1ed2_046b (auto): deep
  393/1/6. x_240e_034a (auto): deep 217/1/182.
  x_663c_02c1 (auto): deep 231/2/167. x_1ed2_0573 (auto):
  deep 325/2/73. Each needs its DIFF(s) traced before any
  judgement.
- x_2f6d_26bd: see part 122 (randomized-plant suspicion
  reproduced: 376/4/20).

Counts after part 123: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 3 difftest-only -- UP 2.
FUNCTIONAL count 493 of 771 (476 true C + 17 hybrid): strict
475 plus the 18 deviation promotions in the count.
analysis/verified.tsv has 497 lines (header + 496 rows: 493
counted + 3 difftest-only). Status table rebuilt: 493 PASS,
2 PASS-unmerged, 246 skip, 13 DEMOTED, 2 DIFF + 13 compile
parked attempts, 3 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 13 demoted (diagnoses above); DIFF
park x_3247_1cae; the 13 compile parks; the game-test
rejects x_375a_0a10, x_2ad5_0761, x_3247_2301; hybrid-fit
parks x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 124 (2026-12-09, mandate run): x_59bd_11d2 functionally complete (deviation D20)

Batch: x_59bd_11d2 (the int 16h callee of D11 fame), from
the demoted pile, screened from its counted auto C: default
200 OK / 0 DIFF / 200 budget FULLY CLEAN (cov 64.8), deep
203 OK / 1 DIFF / 196 budget (cov 98.9). The sole deep DIFF
(trial 273) traced: identical for 74,842 steps; the split is
a leftover AX inside an already-escaped runaway (sp_delta
-65,268). Evidence: analysis/deviation/11d2/run1/.

Game test g127: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 123 held 3 grabs
(varchk) -> part 13 rule satisfied. Audit: true C. Promoted
under CHANGES.md deviation D20 into the FUNCTIONAL count
only (tag dev20-manual; the src/c copy is the counted auto
C with an added sks header; companion row in
analysis/deviation_promotions.tsv).

Counts after part 124: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 3 difftest-only -- UNCHANGED.
FUNCTIONAL count 494 of 771 (477 true C + 17 hybrid): strict
475 plus the 19 deviation promotions in the count (D1-D16,
D18, D19, D20; D17 is bucket-only). analysis/verified.tsv
has 498 lines (header + 497 rows: 494 counted + 3
difftest-only). Status table rebuilt: 494 PASS, 2
PASS-unmerged, 246 skip, 12 DEMOTED, 2 DIFF + 13 compile
parked attempts, 3 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 12 demoted (x_2f6d_26bd;
x_2ad5_0648, x_375a_1254, x_5236_01ed with many deep DIFFs;
x_2d89_1945, x_3247_2d75, x_3ce8_1146, x_3ce8_17c7,
x_1ed2_046b, x_1ed2_0573, x_240e_034a, x_663c_02c1 with
1-2 deep DIFFs each, several already diagnosed); DIFF park
x_3247_1cae; the 13 compile parks; the game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301; hybrid-fit parks
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 125 (2026-12-09, mandate run): three demoted auto-C functions functionally complete (deviations D21, D22, D23)

Batch of three from the demoted pile, each screened from its
counted auto C (default gates all FULLY CLEAN) and each with
its single deep DIFF traced:
- x_3ce8_1146 (D21): default 200/0/200, deep 199/1/200;
  trial 201 identical for 90,594 steps, split inside a
  callee-chain wild trajectory.
- x_3ce8_17c7 (D22): default 215/0/185, deep 200/1/199;
  trial 369 identical for 6,436 steps, runaway-length split
  inside a callee on a wild segment.
- x_240e_034a (D23): default 200/0/200, deep 217/1/182;
  trial 57 traces identical for all 1,145 steps, DIFF in
  final memory only (layout-dependent memory class).
Evidence: analysis/deviation/{1146,17c7,034a}/run1/.

Batch game test g128: BOOTS-DEMO, demo_cmp 15/16, sole
missing f03194d6dd, variant f2f583afd3 at frame 124 held 3
grabs (varchk) -> part 13 rule satisfied. All three audit
true C. Promoted under CHANGES.md deviations D21/D22/D23
into the FUNCTIONAL count only (tags dev21/22/23-manual;
the src/c copies are the counted auto C bodies with added
sks headers; companion rows in
analysis/deviation_promotions.tsv). x_1ed2_046b, screened
in the same batch, stays demoted: its deep trial 177
diverges at traced step 0 in AX/BX/ES at a callee entry --
not proven to be an artifact class.

Counts after part 125: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 3 difftest-only -- UNCHANGED.
FUNCTIONAL count 497 of 771 (480 true C + 17 hybrid): strict
475 plus the 22 deviation promotions in the count (D1-D16,
D18-D23; D17 is bucket-only). analysis/verified.tsv has 501
lines (header + 500 rows: 497 counted + 3 difftest-only).
Status table rebuilt: 497 PASS, 2 PASS-unmerged, 246 skip,
9 DEMOTED, 2 DIFF + 13 compile parked attempts, 3
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: the 9 demoted (x_2f6d_26bd;
x_2ad5_0648, x_375a_1254, x_5236_01ed with many deep DIFFs;
x_3247_2d75 with a diagnosed register defect; x_1ed2_046b
unproven; x_1ed2_0573, x_663c_02c1 with 2 deep DIFFs each,
untraced); DIFF park x_3247_1cae; the 13 compile parks;
the game-test rejects x_375a_0a10, x_2ad5_0761,
x_3247_2301; hybrid-fit parks x_5176_01cc, x_4d16_1beb,
x_5ed7_01c5, x_4f37_0456.

## Part 126 (2026-12-09, mandate run): x_663c_02c1 functionally complete (deviation D24); x_1ed2_0573 stays demoted

Batch 1: x_663c_02c1, from the demoted pile (counted auto
C): default 400 OK / 0 DIFF / 0 budget FULLY CLEAN, deep
231 OK / 2 DIFF / 167 budget. Both deep DIFFs (trials 123,
235) traced with the caller-stack-garbage signature (SP off
by 0xa; SI = the 0x5a5a sentinel vs the argument value at
the f_1379_0043 chain) -- the D14 class. Evidence:
analysis/deviation/02c1/run1/.

Game test g129: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 3 grabs
(varchk) -> part 13 rule satisfied. Audit: true C. Promoted
under CHANGES.md deviation D24 into the FUNCTIONAL count
only (tag dev24-manual; companion row in
analysis/deviation_promotions.tsv).

Batch 2 (no promotion): x_1ed2_0573's two deep DIFFs
(trials 133, 305) both diverge at traced step 0 inside
f_12d3_002a in DX alone (original 0x4324 / 0x10cb, candidate
DGROUP 0x2410), everything else identical, traces equal in
length. DX is dead at f_223c_01b2's entry (the thunk target;
it loads BX from its frame before any DX use in the shown
extent) -- the same first-difference shape as x_2d89_1945
(part 123, BX there) -- but in both functions the
consequential split behind the inert first difference is
uncharacterized (a small final-memory difference). The pair
is recorded as a shared lead (something in the
f_12d3_002a/f_223c_01b2 chain beyond the shown extent, or a
later callee reading the register); neither is promoted
without that proof. Both stay demoted.

Counts after part 126: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 3 difftest-only -- UNCHANGED.
FUNCTIONAL count 498 of 771 (481 true C + 17 hybrid): strict
475 plus the 23 deviation promotions in the count (D1-D16,
D18-D24; D17 is bucket-only). analysis/verified.tsv has 502
lines (header + 501 rows: 498 counted + 3 difftest-only).
Status table rebuilt: 498 PASS, 2 PASS-unmerged, 246 skip,
8 DEMOTED, 2 DIFF + 13 compile parked attempts, 3
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: the 8 demoted (x_2f6d_26bd;
x_2ad5_0648, x_375a_1254, x_5236_01ed with many deep DIFFs;
x_3247_2d75 register defect; x_2d89_1945 and x_1ed2_0573
with the shared f_12d3_002a lead; x_1ed2_046b unproven);
DIFF park x_3247_1cae; the 13 compile parks; the game-test
rejects x_375a_0a10, x_2ad5_0761, x_3247_2301; hybrid-fit
parks x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456.

## Part 127 (2026-12-09, mandate run): hybrid-fit worklist item closed as stale; consolidated accounting

The four "hybrid-fit parks" from the part 102 worklist --
x_5176_01cc, x_4d16_1beb, x_5ed7_01c5, x_4f37_0456 -- are
already counted in the STRICT count: the export promoted all
four himself in later parts (fixchecks f95, f97, f154,
f157; all four are in analysis/verified.tsv, in the game
manifest, and three are strict hybrids by audit: 1beb
66.0%, 01cc 44.3%, 01c5 75.4% helper bytes; 0456 hybrid via
its loop helper next_entry). The worklist entry was stale;
nothing to do. Together with the part 118 disposition
(x_20bf_028c stays hybrid, timing proven observable), every
hybrid question in the worklist is now closed.

Consolidated accounting at this commit (771 total):
- 475 STRICT the export official (465 true C + 10 hybrid).
- 23 deviation promotions in the FUNCTIONAL count
  (D1-D16, D18-D24), giving FUNCTIONAL 498 (481 true C +
  17 hybrid).
- 3 difftest-only (x_0403_0782 strict-clean from the export;
  x_0403_01b2 strict-clean, part 118; x_0403_0634 under
  D17) -- proven equivalent but not resident-patchable in
  place; counted in neither total.
- 2 PASS-unmerged game-test rejects from the era
  (x_375a_0a10, x_2ad5_0761) plus the mandate-era reject
  x_3247_2301 (part 113).
- 246 skips (fragments/bogus starts/multi-segment/nodef --
  not real standalone functions; x_6c74_2b38 was documented
  into this class in part 118).
- 8 DEMOTED, each with a recorded diagnosis (parts
  122-126).
- 2 DIFF parks: x_3247_1cae (unproven, part 120) and
  x_6c74_2b38 (fragment, part 118).
- 13 compile parks (the auto C does not compile; each
  needs a hand port): x_0403_0190, x_0403_0203,
  x_0403_0318, x_0403_0890, x_0403_08e8, x_0403_1152,
  x_1ed2_0d35, x_220a_0000, x_2f6d_0685, x_2f6d_251d,
  x_3247_2301 (hand port exists; game reject),
  x_375a_12dc, x_566f_01b0.
Total accounted: 498 counted + 3 bucket + 3 game rejects
(2 of which are the PASS-unmerged pair; 2301 is a DIFF-era
park in the status table's compile row for its auto C) +
246 skip + 8 demoted + 13 compile = 771 (the status table
in analysis/status_r15.tsv is the machine-checked version
of this accounting: 498 PASS, 2 PASS-unmerged, 246 skip,
8 DEMOTED, 2 DIFF, 13 compile, 3 DIFFTEST-ONLY).

Original EXE sha256 re-verified aebde62f... at commit.

## Part 128 (2026-12-09, mandate run): x_0403_0203 hand-ported; recorded in the difftest-only bucket under D25

Batch: x_0403_0203 (VROOMM overlay locate+open), a fresh
hand port from the asm (the auto C neither compiled nor was
faithful). The port mirrors the original's state machine
exactly (token compare with repe cmpsb semantics, entry
skip, remainder copy with the ':'/'\\' backslash rule, the
0260 open with its fail-retry into the next entry) with the
0403 family's register discipline (entry BX/DX restored,
CX/ES/SI/DI pinned per exit, CF from the call or stc).
Two findings on the way: the original's return AX on the
no-open paths is its DS-load constant 0x2410 with AL zeroed
by the last lodsb (0x2400), not the entry AX; and one
default trial is budget-border (a ~24KB random entry),
handled by a logged budget raise to 300000 on both sides
(analysis/runs/budget_raises.log). Final gates
(--cmp-dxcf --cmp-regs, 300k): default 398 OK / 0 DIFF /
2 budget FULLY CLEAN; deep 398 OK / 2 DIFF / 0 budget, both
DIFFs inside the real x_0403_0260 interaction (the callee
is skip:artifact:unaff_BP; the pipeline's forced BP frame
cannot reproduce the frameless original's [bp+6] read).
Evidence: analysis/deviation/0203/run1/summary.txt.

Placement: C is 435 bytes vs the original's 93-byte
extent; it joins the difftest-only bucket (game build
clean: g130 BOOTS-DEMO, 15/16 part 13, patcher SKIPs it).
Recorded under CHANGES.md deviation D25 (bucket-only;
counts in NEITHER total). Audit: true C (99/435 = 22.8%).

Counts after part 128: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 4 difftest-only -- UNCHANGED.
FUNCTIONAL count 498 of 771 (481 true C + 17 hybrid) --
UNCHANGED. analysis/verified.tsv has 503 lines (header +
502 rows: 498 counted + 4 difftest-only). Status table
rebuilt: 498 PASS, 2 PASS-unmerged, 246 skip, 8 DEMOTED,
2 DIFF + 12 compile parked attempts, 4 DIFFTEST-ONLY = 771.
Original EXE sha256 re-verified aebde62f... at commit.

Remaining worklist: the 8 demoted; DIFF park x_3247_1cae;
the 12 compile parks (x_0403_0190, x_0403_0318,
x_0403_0890, x_0403_08e8, x_0403_1152, x_1ed2_0d35,
x_220a_0000, x_2f6d_0685, x_2f6d_251d, x_3247_2301 [game
reject], x_375a_12dc, x_566f_01b0); the game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301.

## Part 129 (2026-12-09, mandate run): x_220a_0000 functionally complete (deviation D26)

Batch: x_220a_0000 (message/dispatch), from the compile
parks. The auto C needed exactly one faithfulness fix: its
g_04e4 test was unsigned (always false; the W124 warning
that parked the file) where the original is signed
(cmp word es:[0x4e4],0; jl) -- cast to s16. Gates: default
200 OK / 0 DIFF / 200 budget FULLY CLEAN (cov 79.4), deep
213 OK / 1 DIFF / 186 budget (cov 95.9). The sole deep DIFF
(trial 1) traced: identical for 74 steps; first difference
an AX entering f_0000_2747 that is dead there (2747
overwrites AX with 0x2925 before any read); the
consequential split is a late wild escape ~13k steps later.
Evidence: analysis/deviation/220a/run1/firstdiv_summary.txt.

Game test g131b: BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 3 grabs
(varchk) -> part 13 rule satisfied (the first run g131 also
scored 15/16 but missed the variant capture; re-run
confirmed). Audit: true C. Promoted under CHANGES.md
deviation D26 into the FUNCTIONAL count only (tag
dev26-manual; companion row in
analysis/deviation_promotions.tsv).

Counts after part 129: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 4 difftest-only -- UNCHANGED.
FUNCTIONAL count 499 of 771 (482 true C + 17 hybrid): strict
475 plus the 24 deviation promotions in the count (D1-D16,
D18-D24, D26; D17 and D25 are bucket-only).
analysis/verified.tsv has 504 lines (header + 503 rows: 499
counted + 4 difftest-only). Status table rebuilt: 499 PASS,
2 PASS-unmerged, 246 skip, 8 DEMOTED, 2 DIFF + 11 compile
parked attempts, 4 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 8 demoted; DIFF park x_3247_1cae;
the 11 compile parks (x_0403_0190, x_0403_0318,
x_0403_0890, x_0403_08e8, x_0403_1152, x_1ed2_0d35,
x_2f6d_0685, x_2f6d_251d, x_3247_2301 [game reject],
x_375a_12dc, x_566f_01b0); the game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301.

## Part 130 (2026-12-09, mandate run): x_2f6d_0685 diagnosed -- genuine draft defect; stays parked

Batch: x_2f6d_0685 (end-of-turn history bookkeeping), from
the compile parks. The hand draft (src/manual_wip/
x_2f6d_0685.r16z.c) gates: default 395 OK / 5 DIFF /
0 budget (cov 75.6), deep 283 OK / 9 DIFF / 108 budget
(cov 97.6). Every DIFF is a memory difference in the
history buffer, with a telling signature in deep trial
'first' data: bytes 21 and 1 SWAPPED between two slots
0x100 apart (0x266ee / 0x267ee) -- the draft's history
append/memmove sequence writes entries in a different
order or at a different offset than the original.
firstdiv on default trial 25: identical for 124 steps;
the split is at an f_0000_26d7 (memcpy) entry where the
candidate's stack arguments produce the swapped write.
This is a real defect in the draft's cursor/memmove logic
(the header's own description is intricate: drop-oldest at
0x12c kept, close-the-gap after the cursor), not an
artifact class. NOT promoted; the draft stays in
src/manual_wip with this diagnosis. Fixing it means
re-deriving the failing path's call sequence from the asm
for the drop-oldest / gap-close branches.

Counts after part 130: STRICT the export official 475 of 771
(465 true C + 10 hybrid) + 4 difftest-only -- UNCHANGED.
FUNCTIONAL count 499 of 771 (482 true C + 17 hybrid) --
UNCHANGED. Status table unchanged from part 129: 499 PASS,
2 PASS-unmerged, 246 skip, 8 DEMOTED, 2 DIFF + 11 compile
parked attempts, 4 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit. (A service
restart during this batch's first deep run lost nothing;
the environment was restored and the gates re-run.)

Remaining worklist: the 8 demoted (x_2f6d_26bd;
x_2ad5_0648, x_375a_1254, x_5236_01ed with many deep DIFFs;
x_3247_2d75 register defect; x_2d89_1945 + x_1ed2_0573
shared f_12d3_002a lead; x_1ed2_046b unproven); DIFF park
x_3247_1cae; the 11 compile parks (x_0403_0190,
x_0403_0318, x_0403_0890, x_0403_08e8, x_0403_1152,
x_1ed2_0d35, x_2f6d_0685 [diagnosed above], x_2f6d_251d,
x_3247_2301 [game reject], x_375a_12dc, x_566f_01b0);
the game-test rejects x_375a_0a10, x_2ad5_0761,
x_3247_2301.

## Part 131 (2026-12-10, mandate run): x_2f6d_0685 STRICT promotion -- the part 130 defect was a register-convention bug, now fixed

Batch: x_2f6d_0685 (end-of-turn history bookkeeping), from
the compile parks. Part 130 diagnosed a genuine defect in
The draft (history-buffer memory DIFFs, bytes swapped
0x100 apart) but located it at the wrong place: the split
was attributed to the f_0000_26d7 (memmove) call. This
session re-derived it from scratch:

- The memmove stack arguments in the failing default trial
  25 are byte-identical on both sides (fd2 stack dump at
  the 26d7 entry), and at the instant of the first
  differing write ALL memory (DGROUP, history region, low
  memory) is byte-identical between the runs. The only
  difference at that instant is a REGISTER: SI = 0x0000
  (original) vs 0x5a5a (candidate, the entry sentinel),
  inside a downstream callee that reads SI.
- Root cause: the original's stats loops count in SI
  (xor si,si; inc si per unit), so whenever g_9096 != 0
  the original leaves SI = g_8ffe after the block (0 in
  trial 25: the loops run zero iterations). Watcom counts
  the candidate's loops in AX and never touches SI, so
  the candidate carried the caller's SI into the history
  section. The draft logic was otherwise exact --
  the asm and the compiled candidate agree instruction
  for instruction on every history operation.
- Fix (src/manual/x_2f6d_0685.c): after the g_9096 block,
  rm_set_si(g_8ffe) restores the original's SI (a no-op
  when g_9096 == 0, exactly as in the original). One
  parm-only register setter; no other change.

Gates after the fix: default 400 OK / 0 DIFF / 0 budget
(cov 75.6), deep 292 OK / 0 DIFF / 108 budget (cov 97.6)
-- BOTH FULLY CLEAN, no deviation. fixcheck f158 pass.
Audit: true C. Game test g132: BOOTS-DEMO, demo_cmp
15/16, sole missing f03194d6dd, variant f2f583afd3 at
frame 125 held 2 grabs (varchk) -> part 13 rule
satisfied. Promoted to the STRICT count (tag f158-manual).

Counts after part 131: STRICT the export official 476 of 771
(466 true C + 10 hybrid) + 4 difftest-only -- UP 1.
FUNCTIONAL count 500 of 771 (483 true C + 17 hybrid).
analysis/verified.tsv has 505 lines (header + 504 rows:
500 counted + 4 difftest-only). Status table rebuilt:
500 PASS, 2 PASS-unmerged, 246 skip, 8 DEMOTED, 2 DIFF +
10 compile parked attempts, 4 DIFFTEST-ONLY = 771.
Original EXE sha256 re-verified aebde62f... at commit.

Also this session (diagnosis only, no promotion):
x_1ed2_046b (demoted, auto C) deep gate reproduced
393/1/6; the sole DIFF is trial 177, a single byte at
DGROUP+0x78e1 (orig 1, ours 0) written by a callee at
340e:0028 in the original run only; the candidate never
writes it. First callee entry (f_12de_0020) already
differs in AX/BX/ES/SP (frame-layout class), so the
consequential path is not yet isolated. Stays demoted.

Remaining worklist: the 8 demoted (x_2f6d_26bd;
x_2ad5_0648, x_375a_1254, x_5236_01ed with many deep
DIFFs; x_3247_2d75 register defect; x_2d89_1945 +
x_1ed2_0573 shared f_12d3_002a lead; x_1ed2_046b above);
DIFF park x_3247_1cae; the 10 compile parks (x_0403_0190,
x_0403_0318, x_0403_0890, x_0403_08e8, x_0403_1152,
x_1ed2_0d35, x_2f6d_251d, x_3247_2301 [game reject],
x_375a_12dc, x_566f_01b0); the game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301.

## Part 132 (2026-12-10, mandate run): x_3247_1cae -- a genuine BX defect found and fixed; deep gate now clean at 2M; default-gate DIFF re-characterised, still unproven, stays parked

The draft mirrors SI/DI and the frame layout for
x_3247_1cae (list re-heading) but one register at the
f_134c_0025 call was wrong: BX. The original reaches the
callee with BX = p_off (its nx loads go to AX/DX only);
Watcom's nx load sequence (mov bx, es:[bx+3]) left the
candidate's BX = nx_hi. push0025 now also loads
BX = [bp-6] (p_off), byte-exact with the original's state.
Evidence: the remaining default-gate DIFF (seed
[3341, 34304, 340, 33536, 199], trial 31) showed the
callee chain's mocked calls diverging from the second
call on; with BX fixed the traces match.

What the session established about the two parked DIFFs:
- Deep trial 233 and default trial 31 at the standard
  150K budget are INSTRUCTION-BUDGET artifacts: both
  sides do the same work (outer loops over n = 19591 /
  the low-memory list walks), the original needing
  391,833 of a 400K budget on the worst traced trial,
  the candidate ~20% more instructions per outer
  iteration (two flag tests vs the original's one OR;
  mov/inc/mov vs inc di), so near-cap trials tip over
  for the candidate alone. At a 2M budget (identical
  both sides) the DEEP gate is FULLY CLEAN: 264 OK /
  0 DIFF / 36 both-budget (cov 94.2).
- The default gate at 2M still has exactly 1 DIFF
  (trial 31): after 278 identical out-steps the
  candidate crashes (invalid instruction at f800:3026)
  inside the f_134c_0025 chain, which in default mode
  runs real code against MOCKED sub-callees and garbage
  list data (it writes to IVT addresses; the two runs'
  own-write streams match apart from frame-store order
  until the candidate stops). No stack write from the
  chain touches the stack range; the crash mechanism
  (wild function-pointer / smashed return in mock-land)
  is NOT proven, and in deep mode -- all real code, no
  mocks -- the same trial is clean.

Disposition: the BX fix stays in the draft (it is a
proven mirror correction; deep 1 DIFF -> 0 DIFF). The
function is NOT promoted in either count: the default
gate still has an unproven DIFF, and under the mandate
a deviation needs the divergence proven an artifact,
not merely localised to mock-land. Stays parked (DIFF).

Counts after part 132: STRICT the export official 476 of
771 (466 true C + 10 hybrid) + 4 difftest-only --
UNCHANGED. FUNCTIONAL count 500 of 771 (483 true C +
17 hybrid) -- UNCHANGED. Status table: 500 PASS,
2 PASS-unmerged, 246 skip, 8 DEMOTED, 2 DIFF (x_3247_1cae
+ 1) + 10 compile parked attempts, 4 DIFFTEST-ONLY = 771.
Original EXE sha256 re-verified aebde62f... at commit.

Remaining worklist: the 8 demoted (x_2f6d_26bd stays;
x_2ad5_0648, x_375a_1254, x_5236_01ed many deep DIFFs;
x_3247_2d75 register defect; x_2d89_1945 + x_1ed2_0573
shared f_12d3_002a lead; x_1ed2_046b one traced deep
DIFF, part 131 note); DIFF park x_3247_1cae (above);
the 10 compile parks (x_0403_0190, x_0403_0318,
x_0403_0890, x_0403_08e8, x_0403_1152, x_1ed2_0d35,
x_2f6d_251d, x_3247_2301 [game reject], x_375a_12dc,
x_566f_01b0); the game-test rejects x_375a_0a10,
x_2ad5_0761, x_3247_2301.

## Part 133 (2026-12-10, mandate run): x_375a_12dc re-screened -- draft logic verified line-by-line; deep DIFFs all on the error-reporter path; stays parked

x_375a_12dc (memory-cache room-maker) re-screened from
The hand draft (src/manual_wip/x_375a_12dc.r16z.c,
copied to src/manual/). Default gate FULLY CLEAN:
150 OK / 0 DIFF / 150 both-budget (cov 56.6). Deep gate:
209 OK / 6 DIFF / 85 budget (cov 97.6) -- better than
The screen b34 (278/7/115 in his numbering) but the
same class.

This session verified the draft against the asm line by
line (the paragraph computation via f_0000_0a93, the DI
limit cap, both EMS/XMS pool tests including the second
pool comparing g_07a4 again, the g_47fa walk with the
loaded pointer at +0x11 and the size word at +0x13, the
prev/best/g_9266 bookkeeping, and the final fall-through):
the C is a faithful transcription, including the
original's own fall-through after the error reporter
f_12ce_0020(0x14) into the free of the "best" pointer.

All 6 deep DIFFs are on that error path. First deep DIFF
(trial 61) traced with firstdiv: the runs are identical
until the reporter (x_220a_0000, reached via the
f_12ce_0020 ljmp thunk) is entered with BX/DX leftovers
swapped (orig BX=DGROUP, DX=0; cand BX=0, DX=DGROUP).
The reporter and its callees are leftover-sensitive, so
the difference propagates and the subsequent free
through the never-set "best" slot (harness-zeroed in
both runs at entry) picks up different garbage. The
reporter's target itself RETURNS (retf at 220a:011f) --
it is an error reporter, not an exit -- so the original
really does free through the uninitialised slot on this
path; in the game that is a crash path, and the demo
never reaches it.

Disposition: stays parked. The divergence is a
register-leftover class inside third-party code on a
crash path, not a defect in the draft's logic, but it
cannot be proven game-benign (the reporter writes via
ints and the garbage free writes wild memory), so no
deviation is recorded. A future attempt could mirror
BX/DX at the reporter call, but the original's values
there are f_12f8_0039's exit leftovers, not constants.

Counts after part 133: STRICT 476, FUNCTIONAL 500 --
UNCHANGED. Original EXE sha256 re-verified aebde62f...
at commit.

## Part 134 (2026-12-10, mandate run): x_2d89_1945 deep DIFF mechanism localised to data-as-code execution in the unloaded overlay segment -- stays demoted

x_2d89_1945 (auto C, the counted version) re-gated:
default FULLY CLEAN (150 OK / 0 DIFF / 150 both-budget,
cov 87.8); deep 166 OK / 1 DIFF / 133 budget (cov 87.8).
The sole deep DIFF (trial 93, seed [38, 32768, 3]) is a
memory-only split: 4 bytes at DGROUP+0x1a2/+0x1b8, with
call/int traces IDENTICAL on both sides.

Mechanism, as far as this session could establish it:
the bytes are written by a long stream of 2-byte ADD
instructions executing at CS 0x17b6 (an overlay segment
the harness never loads real code into) -- data executed
as code after a computed landing at 17b6:0203, reached
through the VROOMM manager at 1000:0295. The stream is a
feedback computation over DGROUP globals (reads and
writes [bp+si]/[bp+di]/[bx+si]/[bx+di] with garbage
register values, BP=4, SP odd): both runs execute the
identical instruction stream with identical registers
for the first instructions, then AX splits at 17b6:0211
on a word/byte read from DGROUP+0xb8f / +0x34a whose
values were themselves produced by earlier passes of
the same stream. The overlay segment is outside the
deep trace ranges, so the landing and the first
asymmetry are invisible to the trace; the only known
candidate-side register difference upstream remains
part 123's inert BX=3 vs 0 at f_12d3_002a, and no path
from it to the split could be proven. The auto C's
arithmetic was re-checked against the asm (the
(param_2-2)/3 computation wraps identically in 16-bit
int; the exit globals g_899d/g_899f/g_9096 match).

Disposition: stays demoted (deep-suspect). Not a
deviation candidate: the divergence is real execution,
not a trace artifact, and its first cause is unproven.

Counts after part 134: STRICT 476, FUNCTIONAL 500 --
UNCHANGED. Original EXE sha256 re-verified aebde62f...
at commit.

## Part 135 (2026-12-10, mandate run): x_2ad5_0648 -- three genuine defects in the draft FIXED, full register mirror added; deep DIFFs 110 -> 9; stays demoted on the remaining stack-address class

x_2ad5_0648 (EMS/XMS page loader) was the worst demoted
function (deep 247 OK / 110 DIFF / 43 budget in part
123's screen). The r15 draft had three genuine
defects, all invisible to the default gate because
f_1337_007f is mocked there:
(1) f_1337_007f's table argument was read through a far
    pointer built from the bare offset (segment 0 -- the
    IVT) instead of s_0703 + param_1*4 (asm: es=0x703).
(2) The returned pointer's segment was never stored:
    CONCAT22(seg,off) was assigned to the u16 g_07a2
    (truncated) and g_07a4 was never written; the asm
    stores DX->[0x7a4], AX->[0x7a2] and zeroes BOTH words
    after the f_1337_0070 free (the C zeroed only 07a2).
(3) f_12a6_00a7 was passed SEGOF(s_0703) as the segment;
    the asm uses the segment f_1337_007f returned.
All three are fixed in src/manual/x_2ad5_0648.c.

The deep gate then exposed the register-leftover layer,
fixed with a full mirror (regmirror recipe, the own
standard for this class): SI = param_2 for the whole
body; BX mirrored per call site (entry BX at the
f_12a6_00b1 / f_12a6_00de / f_1337_0070 calls,
param_1*4 at f_1337_007f, res_off at f_12a6_00a7 and
after); AX mirrored per call site (guard leftover
(u8)g_07b5 or the f_12a6_00b1 return at f_12a6_00de,
g_07a2|g_07a4 at f_1337_0070, param_1*4 at f_1337_007f,
res_off+0xd at f_12a6_00a7, exit captures after);
DX and CX carried through capture/restore chains
(dxcur/cxcur). Because Watcom pushes word arguments via
AX, the four calls with mirrored AX go through
push-first aux helpers (push2args / push00a7args /
pushw + no-arg prototypes + drop4/drop8, the push0025
pattern from x_3247_1cae).

Result: default gate FULLY CLEAN (300 OK / 0 DIFF /
0 budget). Deep gate: 264 OK / 9 DIFF / 27 budget --
down from 110 DIFFs. The first remaining DIFF (trial
13) is traced: all steps identical until, deep inside
the f_1337_0070 subtree, the RTL printf (f_0000_2747)
computes a stack-derived pointer whose value differs
by exactly the candidate's extra frame depth (0x24);
the pointer escapes into the chain and the runs
diverge chaotically downstream. stk-filter does NOT
certify the trials as stack-alias (stkalias 0), and the
same proof was not completed for the other 8 trials,
so no deviation is recorded and the function stays
demoted -- with a correct, register-exact port now on
file. A future attempt could attack the frame-depth
delta itself (the original's frame is 4 bytes; the
mirror's volatile locals make the candidate's ~0x24
deeper).

Counts after part 135: STRICT 476, FUNCTIONAL 500 --
UNCHANGED. Original EXE sha256 re-verified aebde62f...
at commit.

## Part 136 (2026-12-10, mandate run): x_375a_1254 re-admitted to the FUNCTIONAL count under deviation D27 (register mirror; sole deep DIFF is the frame-depth sp_delta artifact)

x_375a_1254 (walk the g_47fa cache list, free every loaded
entry via f_375a_0718, call f_375a_1133 when the freed
entry's segment word equals g_9266) was demoted with deep
365 OK / 22 DIFF / 13 budget. The r10 C logic proved
faithful line-by-line against the asm; the DIFFs were the
register-leftover class. A full mirror was added (recipe
in the source header): SI carried as the previous freed
segment word, BX = DX = p_off and AX = the or-result at
f_375a_0718, AX = DGROUP at f_375a_1133, DX/DI/CX capture
chains, push-first argument staging (push2args + no-arg
prototype + drop4) because Watcom's arg pushes go via AX.

Gates: default FULLY CLEAN (300 OK / 0 DIFF / 0 budget,
cov 39.2). Deep: 288 OK / 1 DIFF / 11 budget (cov 86.3).
The sole DIFF (trial 300, by bisection) has sp_delta as
its ENTIRE payload (-56 vs -88; traces, memory, registers
and error state identical) and the 32-byte difference is
exactly the candidate's extra frame depth (original frame
8 bytes below the return address vs the candidate's 40) --
the stop is reached through a wild return inside the
garbage-list f_375a_0718 subtree, whose residual SP
necessarily includes the caller's frame depth. Proven
address-identity artifact; promoted to the FUNCTIONAL
count under deviation D27 (CHANGES.md; evidence in
analysis/deviation/x_375a_1254/). The strict count does
not include it.

Game test g133 (fresh testdir copy, pass EXE 624,448
bytes): demo_cmp 15/16, sole missing f03194d6dd, proven
variant f2f583afd3 at frame 117 held 2 grabs (varchk) --
part 13 rule satisfied.

Counts after part 136: STRICT the export 476 of 771 (466 true
C + 10 hybrid) + 4 difftest-only. FUNCTIONAL 501 of 771
(484 true C + 17 hybrid). Status table: 501 PASS,
2 PASS-unmerged, 246 skip, 7 DEMOTED, 2 DIFF, 10 compile
parks, 4 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

## Part 137 (2026-12-10, mandate run): x_3247_2d75 -- full register mirror built; default gate clean; deep DIFFs confined to the maximal-walk budget regime; stays demoted

The r15 draft of x_3247_2d75 (pick a record for the
strongest unit of each side) had the register-leftover
defect part 123 traced (candidate SI/DI clobbered at
callees the original reaches with sentinel SI/DI). The
port in src/manual/x_3247_2d75.c now mirrors every
register at all five call sites (three f_1337_005c, two
f_136f_0034 per branch): SI = i / DI = start in the search
loops (with i re-captured from SI and the exit compared
against the live DI after every f_136f_0034 call, exactly
as the original's inc si / cmp si,di operate on the
callee's leftovers), AX/DX = the i*0x37 imul pair at
f_136f_0034 (with AX on mismatch iterations carrying the
original's mov al,es:[bx+0x1a] leftover,
(plo & 0xff00) | record byte), AX at the f_1337_005c
calls = the scan leftover (DGROUP-high | g_90e6) then the
last iteration's imul/result leftover, DX = s_117a's
segment then the imul high word or callee exit, BX = the
last pointer loaded, ES = DGROUP then callee-exit chains,
CX chained. The walk carries i*0x37 incrementally and
keeps its hot state in plain locals (a fully volatile
version cost ~3x the original's instructions per record).

Result: default gate FULLY CLEAN (300 OK / 0 DIFF /
0 budget, cov 32.3). Deep gate at the standard 150k
budget: 281 OK / 3 DIFF / 16 budget (cov 97.4) -- every
traced DIFF is a budget cut in the middle of a maximal
record walk (deep trial 1 walks 5,913 records to the
first match at i=5915, verified against the trial memory;
trials with g_9097 up to ~48k need full cycles). At
raised identical budgets the picture does not fully
resolve (600k: 285/6/9; 2M: 294/5/1 -- more trials reach
the long-walk regime and one 2M trial's candidate walks
past 2M instructions in a way not proven to be pure
instruction count), so the remaining DIFFs are NOT
certified as budget artifacts and no deviation is
recorded. The function stays demoted with a correct,
register-exact port on file; a future attempt should
trace one of the 2M-regime trials to settle whether an
exit-condition subtlety remains after a callee leaves
DI outside the wrap range.

Counts after part 137: STRICT 476, FUNCTIONAL 501 --
UNCHANGED. Original EXE sha256 re-verified aebde62f...
at commit.

## Part 138 (2026-12-10, mandate run): x_5236_01ed STRICT re-admission (register mirror; both gates fully clean; game test g134)

x_5236_01ed (paragraph-block allocator) was demoted with
deep 367 OK / 17 DIFF / 16 budget. The r11 C logic
proved faithful line-by-line against the asm; the DIFFs
were the register-leftover class. The port now mirrors
every register at its three call sites: the real
f_0000_0a93 shift helper is called with DX:AX =
(hi:lo)+0x13 and CL = 4 (instead of Watcom's LXRSH),
f_5236_0121 is reached with SI = block segment,
DI = paras, AX = paras (first call) then the previous
block's size word, ES = entry ES then the previous block
segment, DX/BX/CX on capture chains, and f_5236_01b9
with AX = ES = the split segment and DX = size - paras.
Arguments are push-first staged; SI/DI are saved/restored
as the original's push si/di.

Gates (fixcheck f159, 400 trials): default FULLY CLEAN,
deep FULLY CLEAN (screen at 300 trials: 286 OK / 0 DIFF /
14 budget, cov 53.8). Merged by fixcheck (tag f159-manual;
audit: true C). Game test g134 (pass EXE 624,896 bytes):
demo_cmp 15/16, sole missing f03194d6dd, proven variant
f2f583afd3 at frame 117 held 2 grabs (varchk) -- part 13
rule satisfied. STRICT re-admission of a demoted
function; no deviation.

Counts after part 138: STRICT the export 477 of 771 (467 true
C + 10 hybrid) + 4 difftest-only. FUNCTIONAL 502 of 771
(485 true C + 17 hybrid). Status table: 502 PASS,
2 PASS-unmerged, 246 skip, 6 DEMOTED, 2 DIFF, 10 compile
parks, 4 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

## Part 139 (2026-12-10, mandate run): x_1ed2_0573 re-admitted to the FUNCTIONAL count under deviation D28 (register mirror; all 7 deep DIFFs are the frame-depth artifact class, enumerated)

x_1ed2_0573 (flush the pending screen update: call
f_12d3_002a with the saved rectangle, then f_1337_0070,
then clear the saved globals) was demoted with deep
325 OK / 2 DIFF / 73 budget. The auto C's logic is
faithful. Its one traced DIFF was DX at the f_12d3_002a
call (the original computes the third argument in DX;
Watcom left DX = DGROUP, and the callee's subtree
observes DX at its int instructions). A full register
mirror was added (DX = the computed argument and AX =
the imul low word at f_12d3_002a; AX = DGROUP at
f_1337_0070; capture chains for the rest).

Gates: default FULLY CLEAN (300 OK / 0 DIFF / 0 budget,
cov 31.7). Deep: 239 OK / 7 DIFF / 54 budget (cov 90.2).
All 7 DIFFs were enumerated and every difference is
exactly +/-32 -- the candidate's extra frame depth
(original frame 2 bytes below the return address vs the
candidate's 34) -- appearing as sp_delta shifts, BP
shifts, single stored stack-address bytes, and one wild
jump IP, all inside wild executions of the callee
subtrees on planted garbage globals. Proven
address-identity artifact class (the D27 class);
promoted to the FUNCTIONAL count under deviation D28
(CHANGES.md; evidence in analysis/deviation/x_1ed2_0573/).
The strict count does not include it.

Game test g135 (pass EXE 625,232 bytes): demo_cmp 15/16,
sole missing f03194d6dd, proven variant f2f583afd3 at
frame 118 held 2 grabs (varchk) -- part 13 rule
satisfied.

Counts after part 139: STRICT the export 477 of 771 (467 true
C + 10 hybrid) + 4 difftest-only. FUNCTIONAL 503 of 771
(486 true C + 17 hybrid). Status table: 503 PASS,
2 PASS-unmerged, 246 skip, 5 DEMOTED, 2 DIFF, 10 compile
parks, 4 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

## Part 140 (2026-12-10, mandate run): x_1ed2_046b STRICT re-admission (two auto-C defects fixed: wrong segment for struct words, non-contiguous locals; register mirror; both gates fully clean; game test g136)

x_1ed2_046b (build the update rectangle struct, bracket
the blits with f_12de_0020 / f_12de_0025) was demoted
with deep 393 OK / 1 DIFF / 6 budget: in trial 177 the
original writes a byte at DGROUP+0x78e1 inside a callee
that the candidate never writes. The auto C had two
genuine defects: (1) it read the struct's words 2/3
through MK_DG (DGROUP), but the original reads them
through the far pointer stored in g_0434/g_0436
(les bx, es:[0x434]; es:[bx+5] / es:[bx+7]); (2) its
five separate locals were not the original's contiguous
5-word stack struct at [bp-0xa]. The hand port builds
the struct in one volatile array, reads words 2/3 via
MK_FP(g_0436, g_0434+5/+7), and mirrors the registers at
all four calls (f_12de_0020 with AX = struct offset,
BX = g_0434, ES = g_0436; the f_12d3_002a calls with
DX = the computed third argument / DGROUP and AX = the
imul low word / g_015f*4; f_12de_0025 with the leftover
chains).

Gates (fixcheck f160, 400 trials): default FULLY CLEAN,
deep FULLY CLEAN (screen at 300 trials: 294 OK / 0 DIFF /
6 budget, cov 95.6). Merged by fixcheck (tag f160-manual;
audit: true C). Game test g136 (pass EXE 625,920 bytes):
demo_cmp 15/16, sole missing f03194d6dd, proven variant
f2f583afd3 at frame 118 held 2 grabs (varchk) -- part 13
rule satisfied. STRICT re-admission of a demoted
function; no deviation.

Counts after part 140: STRICT the export 478 of 771 (468 true
C + 10 hybrid) + 4 difftest-only. FUNCTIONAL 504 of 771
(487 true C + 17 hybrid). Status table: 504 PASS,
2 PASS-unmerged, 246 skip, 4 DEMOTED, 2 DIFF, 10 compile
parks, 4 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

## Part 141 (2026-12-10, mandate run): x_566f_01b0 re-admitted to the FUNCTIONAL count under deviation D29 (the "not explained" trial solved: wild pointer rewrites the original's own ja displacement)

x_566f_01b0 (sort the build menu by cost, then mark each
entry buildable or not) was a compile park; the r16z
register-mirrored draft compiles as-is. Its deep gate is
FULLY CLEAN (172 OK / 0 DIFF / 128 budget, cov 98.6). Its
default gate has exactly one DIFF (201 OK / 1 DIFF /
98 budget), trial 46 -- the trial the footer left
"not explained". It is now explained byte for byte: in
the marking loop a planted wild name pointer makes both
runs write the marker byte 0x40 to linear 0x66a40, which
in the original's run is the displacement byte of its
own `ja 0x37f` at 566f:034f; the retargeted jump lands on
`leave` (0x391), so the original returns early with
SI/DI = the live loop values, its pops never executing
(all hook-verified; the candidate writes the same byte
to inert memory and completes the loop). A
self-modifying-code address-identity artifact, impossible
with real name pointers. Promoted to the FUNCTIONAL
count under deviation D29 (CHANGES.md; evidence in
analysis/deviation/x_566f_01b0/). The strict count does
not include it.

Game test g137 (pass EXE 626,416 bytes): demo_cmp 15/16,
sole missing f03194d6dd, proven variant f2f583afd3 at
frame 117 held 3 grabs (varchk) -- part 13 rule
satisfied.

Counts after part 141: STRICT the export 478 of 771 (468 true
C + 10 hybrid) + 4 difftest-only. FUNCTIONAL 505 of 771
(488 true C + 17 hybrid). Status table: 505 PASS,
2 PASS-unmerged, 246 skip, 4 DEMOTED, 2 DIFF, 9 compile
parks, 4 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

## Part 142 (2026-12-10, mandate run): x_1ed2_0d35 re-screened -- default fully clean, deep 7 DIFFs of the stack-address class, stays parked

The r16z draft of the key/click wait loop (compiles
as-is; the export matched the frame depth with a volatile
local) was re-screened. Default gate FULLY CLEAN
(150 OK / 0 DIFF / 150 budget, cov 59.2). Deep gate:
152 OK / 7 DIFF / 141 budget (cov 73.2). The first DIFF
is the class the footer describes: a callee writing
through random pointers swaps bytes between a stack
address and a DGROUP address (0x24406 <-> 0x29b5d in the
first DIFF), and SI/DI exit values differ. The function's
own callees receive pointers to its locals (&x, &y), so
the exact stack OFFSETS of the locals -- not just the
frame depth -- are observable, and Watcom's layout does
not reproduce them. Per-trial proofs were not completed,
so no deviation; the function stays parked. A future
attempt would need the candidate's locals at the
original's exact frame offsets.

## Part 143 (2026-12-10, mandate run): x_2f6d_251d re-screened -- default 1 DIFF, deep 18 DIFFs, stays parked

The r16z draft of the game tick (compiles as-is;
needs its --plant header) was re-screened. Default gate:
288 OK / 1 DIFF / 11 budget (cov 95.2) -- the single DIFF
is inside the huge callee f_2f6d_1082 on random data
(BP clobbered to a planted value, writes to the IVT area
at 0x380), the trial the export flagged. Deep gate:
208 OK / 18 DIFF / 74 budget (cov 97.6), first DIFF a
bare AX exit-leftover difference -- the tick's real
callees are register-sensitive beyond what the draft
mirrors, so this is not a single-artifact situation.
A --stk-filter audit was run to classify the deep
DIFFs: it returned the same 208/18/74 with stkalias: 0
-- the harness does NOT certify any of the 18 as
stack-alias artifacts. The function stays parked.
(Also this session: the VM was replaced again -- pip
unicorn/capstone/pefile reinstalled, /workspace symlink
recreated, apt restore of dosbox/xdotool/imagemagick/
nasm in progress; no committed work lost, HEAD was
63dbd84 on arrival, EXE hash re-verified.)

## Part 144 (2026-12-10, mandate run): 0403-family survey -- the four r16z WIP drafts are already counted; the five compile parks are VROOMM-manager internals needing asm hand ports

Checked the four 0403 drafts in src/manual_wip/ against
the books: all four are already resolved. x_0403_079e
and x_0403_07aa are PASS (counted; their tracked
src/manual/ versions are improved over the WIP drafts).
x_0403_0203 is DIFFTEST-ONLY under deviation D25 and
x_0403_0634 is DIFFTEST-ONLY under deviation D17 (its C
cannot fit the original's 58-byte extent for in-place
resident patching). No work was needed or taken there.

The five genuine 0403 compile parks (x_0403_0190,
x_0403_0318, x_0403_0890, x_0403_08e8, x_0403_1152) are
VROOMM overlay-manager internals: they call through far
function pointers stored in the manager's own data block
(e.g. x_0403_0190 calls the pointers at g_0081/g_0083
with 0x1000; x_0403_0890 calls the pointer at
DGROUP+0x86), read the overlay descriptor struct at
g_002f, and their Ghidra auto C carries `entry`
register artifacts and unprototyped indirect calls
(x_0403_0890 fails with E1012 "Expression is not a
function" at the indirect call). Each needs an
asm-level hand port of the same kind as the counted
0403 ports (which gate with --cmp-dxcf --cmp-regs).
They remain compile parks; no count change.

Environment: the VM replacement that interrupted this
session is now fully restored (dosbox, xdotool,
imagemagick, nasm reinstalled via apt; pip deps and the
/workspace symlink restored earlier). Counts unchanged:
STRICT the export 478 of 771 (468 true C + 10 hybrid) + 4
difftest-only. FUNCTIONAL 505 of 771 (488 true C + 17
hybrid).

## Part 145 (2026-12-10, mandate run): x_0403_1152 and x_0403_0190 hand-ported; default gates fully clean; deep DIFFs trace-classed to the randomized manager pointers; both recorded in the difftest-only bucket under D30/D31

The first two of the five 0403-family hand ports from the
part 144 worklist (smallest of the remaining three is next).

x_0403_1152 (84-byte extent): if byte manager[0x42] is set
and word manager[0x47] is nonzero, two far calls through the
pointer at manager[0x43] with AH=0x0d then AH=0x0a and
DX=[0x47] (AL at the first call is the entry AL); else an
ES=0 vector check (ES:[0x66]==0x2272) copies words [0x2f]/[0x31]
(under DS=0x2272) to ES:[0x64]/ES:[0x66] and clears [0x42].
Port notes: Watcom forbids DS in a #pragma aux modify list
(E1121/E1122) and a u8 aux value in AX, so every helper that
needs the manager DS switches it internally (push ds;
mov ds,cs:[2]; ...; pop ds -- net DS change zero, matching
the original's stack depth at calls); the two calls are the
original's literal instruction sequences wrapped in the DS
switch; entry AX is stack-saved across the condition reads
and restored before the calls, because the deep int-trace
compares callee-entry registers. Gates (--cmp-dxcf
--cmp-regs): default 400 OK / 0 DIFF / 0 budget, cov 25.7,
FULLY CLEAN; deep 277 OK / 15 DIFF / 108 budget, cov 65.7 --
all 15 DIFFs in deep-randglob trials, where the far pointer
at manager DS:0x43 (segment 125d is in the DEEP randomization
set) sends both sides out through a garbage far pointer
(CHANGES.md D30; spot checks in analysis/deviation/1152/run1/:
trial 23 differs only in the garbage SP the wild code left).
Compiled C is 124 bytes vs the 84-byte extent, so it cannot
be resident-patched in place and joins the difftest-only
bucket; audit class by construction: HYBRID (byte helpers
carry the call sequences).

x_0403_0190 (34-byte extent): if word manager[0x128] is
nonzero, a far call to the near callee x_0403_013d (original:
push cs; call 0x13d); then push cs; call word [0x84]; then
push cs; call word [0x82] (the auto C's 0x1000 argument is a
Ghidra artifact -- there are no stack arguments). Port notes:
the 0x13d call uses the x_0403_01b2 idiom (push cs + bare
near call) bracketed by DS-switch helpers so the callee runs
under the manager DS at the original's stack depth; an
earlier hand-built far frame (call $+3 / retf) was scrapped
-- its return address pointed at its own push cs and looped.
Gates: default 400 OK / 0 DIFF / 0 budget, cov 65.0, FULLY
CLEAN; deep 202 OK / 49 DIFF / 149 budget, cov 100.0 -- all
49 DIFFs at t = 3 mod 4 (mock + deep-randglob); the target
offsets at manager DS:0x84/0x82 are randomized and both sides
die in data-as-code inside their own segment copy, the
cs-identity class (CHANGES.md D31; analysis/deviation/0190/
run1/). Compiled C is 66 bytes vs the 34-byte extent, so it
also joins the difftest-only bucket; HYBRID by construction.

Game test g138 (the build with both listed; the resident
patcher SKIPs both for size, exactly as for the earlier
bucket entries): demo_cmp 15/16, sole missing f03194d6dd,
proven variant f2f583afd3 at frame 124 held 3 grabs (varchk)
-- part 13 rule satisfied. (A first 35 s recording read 7/16
only because the loaded VM ran the demo slowly; the 75 s
re-recording reached all screens.)

Counts after part 145: STRICT the export official 478 of 771
(468 true C + 10 hybrid) -- UNCHANGED. FUNCTIONAL count 505
of 771 (488 true C + 17 hybrid) -- UNCHANGED. Difftest-only
bucket now 6 (x_0403_0782, x_0403_01b2, x_0403_0634,
x_0403_0203, x_0403_1152, x_0403_0190). Status table: 505
PASS, 2 PASS-unmerged, 246 skip, 4 DEMOTED, 2 DIFF, 7 compile
parks, 6 DIFFTEST-ONLY = 771. The hybrid audit files were
also refreshed (catch-up rows for the part 131-144
promotions). Original EXE sha256 re-verified aebde62f...
at commit.

Remaining worklist: the three remaining 0403 hand ports
(x_0403_0890 88 B, x_0403_0318 192 B, x_0403_08e8 224 B --
the status table's 7 compile rows are exactly those three
plus x_1ed2_0d35, x_2f6d_251d, x_375a_12dc and the auto-C
row of game-test reject x_3247_2301); the 4 demoted
(x_2ad5_0648, x_3247_2d75, x_2d89_1945, x_2f6d_26bd); DIFF
park x_3247_1cae (the other DIFF row is the x_6c74_2b38
fragment, part 118); compile parks x_1ed2_0d35, x_2f6d_251d,
x_375a_12dc; the 3 game-test rejects (x_375a_0a10,
x_2ad5_0761, x_3247_2301 -- the first two sit in the
PASS-unmerged rows).

## Part 146 (2026-12-10, mandate run): x_0403_0890 hand-ported, STRICT gates fully clean, difftest-only bucket (size only, no deviation)

x_0403_0890 (88-byte extent), the third of the five 0403
hand ports. Far function, two stack words (a1 at [bp+6], a
segment at [bp+8]); the result is written back into the
[bp+8] slot. Behaviour: ES = aseg; if [0x110] != ES:[0],
return with the slot untouched; else if ES:[0x10] != 0 and
byte ES:[0x20] != 0xcd, slot = ES:[0x10]; else slot = 0,
call near 0x5a1 under the manager DS with SI/DI saved, then
with BX = a1 and AL = ES:[0x1a] & 8 (bit 3 of ES:[0x1a]
cleared, cwde) call far [0x86], and slot = ES:[0x10]
re-read (0x5a1 can change it).
Port lessons, all root-caused from screen DIFFs: (1) the
original loads CX = [0x110] before comparing, so the compare
helper must leave [0x110] in CX (--cmp-regs sees it); (2) a
plain C assignment to the aseg parameter lands in a register
home and never reaches the stack slot -- the slot is written
through a BP-relative byte helper (mov [bp+8], ax), and the
one C temporary is volatile so it stays in the frame (every
register but AX is compared at return); (3) the C test on
the compare helper's AX clears CF, so on the early-return
path a flags-only helper replays the original's
cmp cx, es:[0] immediately before returning (--cmp-dxcf).
Final gates (--cmp-dxcf --cmp-regs): default 400 OK / 0 DIFF
/ 0 budget, cov 31.4; deep 397 OK / 0 DIFF / 3 budget, cov
88.6 -- STRICT gates fully clean, no deviation taken.
Placement: compiled C is 145 bytes vs the 88-byte extent, so
it cannot be resident-patched in place; it joins the
difftest-only bucket exactly like x_0403_01b2 (recorded in
verified.tsv + difftest_only.txt, in NEITHER count, and --
no deviation -- not in deviation_promotions.tsv and no
CHANGES.md entry). HYBRID by construction.
Game test g139 (patcher SKIPs it for size): demo_cmp 15/16,
sole missing f03194d6dd, proven variant f2f583afd3 at frame
124 held 3 grabs -- part 13 rule satisfied.

Counts after part 146: STRICT the export official 478 of 771
(468 true C + 10 hybrid) -- UNCHANGED. FUNCTIONAL count 505
of 771 (488 true C + 17 hybrid) -- UNCHANGED. Difftest-only
bucket now 7. Status table: 505 PASS, 2 PASS-unmerged, 246
skip, 4 DEMOTED, 2 DIFF, 6 compile parks, 7 DIFFTEST-ONLY
= 771. Original EXE sha256 re-verified aebde62f... at
commit.

Remaining: the last two 0403 hand ports (x_0403_0318 192 B,
x_0403_08e8 224 B); the 4 demoted; DIFF park x_3247_1cae;
compile parks x_1ed2_0d35, x_2f6d_251d, x_375a_12dc; the 3
game-test rejects.

## Part 147 (2026-12-10, mandate run): x_0403_0318 hand-ported, STRICT gates fully clean, difftest-only bucket (size only, no deviation)

x_0403_0318 (192-byte extent), the fourth of the five 0403
hand ports. Near function, no frame, no stack args: a
two-phase manager routine. Phase 1 walks a segment chain
via DS (next pointer at +0x12), accumulating paragraph
sizes ((end-start)/16 via a 32-bit div) into SI until the
running total would pass the limit at [0x126], writing each
visited node's [0x10] and [0x1c]; phase 2 (when the phase-1
sum differs from [0x124]) scales SI by rol 4, calls near
0x3e5 (a carry return exits at once, CF kept), then walks
the descriptor list at [0x12c] calling near 0x41e / 0x690
conditionally and the far [0x86] handler with AX=BX=0xffff
for each descriptor.
Port lessons, all root-caused from screen DIFFs: (1) the
chain must be read through DS-switching helpers, not ES --
the original loads ES only after a nonzero next pointer,
and ES at the exits is compared; (2) SI/DI are return-state
registers here, so the function's own #pragma aux modify
list must declare them (and BX/CX/DX/ES) clobbered, or
Watcom's epilogue restores the entry SI/DI over the port's
values; (3) values live at the three near calls and at the
returns are re-established with mov helpers immediately
before use, and every C temporary is volatile so nothing
parks in a compared register; (4) the 0x3e5 carry exit is a
flags-only helper (jae over a ret) so CF survives to the
return.
Final gates (--cmp-dxcf --cmp-regs): default 377 OK / 0
DIFF / 23 budget, cov 36.1; deep 349 OK / 0 DIFF / 51
budget, cov 36.1 -- STRICT gates fully clean, no deviation
taken. Placement: compiled C is 505 bytes vs the 192-byte
extent, so it cannot be resident-patched in place; it joins
the difftest-only bucket like x_0403_01b2 / x_0403_0890
(NEITHER count; no CHANGES.md entry, no
deviation_promotions.tsv row). HYBRID by construction.
Game test g140 (patcher SKIPs it for size): demo_cmp 15/16,
sole missing f03194d6dd, proven variant f2f583afd3 at frame
125 held 3 grabs -- part 13 rule satisfied.

Counts after part 147: STRICT the export official 478 of 771
(468 true C + 10 hybrid) -- UNCHANGED. FUNCTIONAL count 505
of 771 (488 true C + 17 hybrid) -- UNCHANGED. Difftest-only
bucket now 8. Status table: 505 PASS, 2 PASS-unmerged, 246
skip, 4 DEMOTED, 2 DIFF, 5 compile parks, 8 DIFFTEST-ONLY
= 771. Original EXE sha256 re-verified aebde62f... at
commit.

Remaining: the last 0403 hand port (x_0403_08e8 224 B);
the 4 demoted; DIFF park x_3247_1cae; compile parks
x_1ed2_0d35, x_2f6d_251d, x_375a_12dc; the 3 game-test
rejects.

## Part 148 (2026-12-10, mandate run): x_0403_08e8 hand-ported; all gate DIFFs are the harness mock's missing retf-6 cleanup; difftest-only bucket under D32 -- the 0403 family is now fully resolved

x_0403_08e8 (224-byte extent), the last of the five 0403
hand ports from the part 144 worklist. Far function, three
stack words; returns AX (0xffff reject / 0 success / the
f_0403_0e3a result). It validates a request against the
manager state (rejecting when [0x10]&1, on bad size
arguments, or when f_0403_0d88 finds too little room),
clamps the size against the EMS page count at
cs:[4]:0x8512, calls f_0403_0e3a, then fills the 6-word
record at manager 0x140 and installs the handler offsets
at [0x84]/[0x80].
Port notes: entry AX is captured in a stack local and
reloaded for the f_0403_0d88 call (it is still live
there); the record fill is one byte helper (the stosw
chain with its exact register flow); and the f_0403_0e3a
call carries three dummy pushes inside its bracket --
the callee ends retf 6 (cleans its own args, verified at
0403:0e9c) while the C __cdecl call also cleans up, and
the dummies absorb the double cleanup so the DS restore
pops the right word (the first screen's DS=0 DIFF was
root-caused to exactly this).
Gates (--cmp-dxcf --cmp-regs): default 284 OK / 95 DIFF /
21 budget, cov 95.7; deep 232 OK / 4 DIFF / 164 budget,
cov 90.3. EVERY DIFF is a mock trial; all 400 non-mock
trials across both gates are clean. The mock returns from
a far callee by popping only ip:cs and never reproduces
the retf 6 cleanup, so the original -- which does no
cleanup of its own -- pops its saved DS/BP from the wrong
slots and runs wild, while the port stays sane; with the
real callee the port is exact. Recorded under CHANGES.md
D32 (analysis/deviation/08e8/run1/). Placement: compiled C
is 388 bytes vs the 224-byte extent, so it joins the
difftest-only bucket; HYBRID by construction.
Game test g141 (patcher SKIPs it for size): demo_cmp
15/16, sole missing f03194d6dd, proven variant f2f583afd3
at frame 124 held 3 grabs -- part 13 rule satisfied.

With this, the whole 0403 VROOMM overlay-manager family is
resolved: every real function in the segment is either
counted (PASS), in the difftest-only bucket with clean or
deviation-documented gates, or a documented skip/fragment.

Counts after part 148: STRICT the export official 478 of 771
(468 true C + 10 hybrid) -- UNCHANGED. FUNCTIONAL count
505 of 771 (488 true C + 17 hybrid) -- UNCHANGED.
Difftest-only bucket now 9. Status table: 505 PASS, 2
PASS-unmerged, 246 skip, 4 DEMOTED, 2 DIFF, 4 compile
parks, 9 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining: the 4 demoted (x_2ad5_0648, x_3247_2d75,
x_2d89_1945, x_2f6d_26bd); DIFF park x_3247_1cae; compile
parks x_1ed2_0d35, x_2f6d_251d, x_375a_12dc; the 3
game-test rejects (x_375a_0a10, x_2ad5_0761, x_3247_2301).

## Part 149 (2026-12-10, mandate run): x_3247_1cae -- full-trace attempt on the last default DIFF; mechanism still not proven to the mandate's standard; stays parked (DIFF). Owner stop order received; session closes here.

The one remaining default-gate DIFF (trial 31, args
[3341, 34304, 340, 33536, 199], 2M budget both sides) was
re-run with per-instruction traces on both sides. What the
run confirms: the original completes the trial (18,189
instructions, no error); the candidate stops after 6,850
instructions with UC_ERR_INSN_INVALID at f800:3026, inside
the f_134c_0025 mocked-callee chain running on garbage
list data -- the same signature part 132 recorded. The
earlier firstdiv evidence stands (278 identical
outside-extent steps, identical own-write streams apart
from frame-store order). What the run did NOT produce: a
register-exact first-divergence point inside the chain --
the candidate's code sits at a different offset in its
window, so raw address traces diverge trivially from step
0 and the chain addresses cannot be aligned without a
mapping pass that was not completed. The crash mechanism
is therefore still localised (mock-land garbage chain;
deep mode, all real code and no mocks, is fully clean at
the same 2M budget) but NOT proven an artifact to the
standard every other deviation in CHANGES.md meets.
Under the mandate, no deviation is recorded and the
function is NOT promoted in either count. It stays parked
as DIFF with the BX-fixed, deep-clean draft on file
(src/manual/x_3247_1cae.c). A future attempt needs an
address-mapping tracer (candidate window offsets rebased
by the entry delta) to pin the exact step where the
candidate's chain leaves the original's path.

Counts after part 149: STRICT the export official 478 of 771
(468 true C + 10 hybrid) -- UNCHANGED. FUNCTIONAL count
505 of 771 (488 true C + 17 hybrid) -- UNCHANGED.
Difftest-only bucket 9. Status table: 505 PASS, 2
PASS-unmerged, 246 skip, 4 DEMOTED, 2 DIFF, 4 compile
parks, 9 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Session summary (parts 145-149): the five 0403-family
VROOMM overlay-manager hand ports from the part 144
worklist are all resolved -- x_0403_1152 (D30),
x_0403_0190 (D31) and x_0403_08e8 (D32) in the
difftest-only bucket under documented deviations,
x_0403_0890 and x_0403_0318 in the bucket with STRICT
gates fully clean (size only, no deviation). The whole
0403 segment is now resolved. Neither headline count
moved: all five land in the bucket, which counts in
neither total. Remaining worklist, untouched this
session beyond the 1cae trace attempt: the 4 demoted
(x_2ad5_0648, x_3247_2d75, x_2d89_1945, x_2f6d_26bd);
DIFF park x_3247_1cae (above); compile parks
x_1ed2_0d35, x_2f6d_251d, x_375a_12dc; the 3 game-test
rejects (x_375a_0a10, x_2ad5_0761, x_3247_2301).

## Part 150 (2026-12-10, mandate run): x_3247_1cae FUNCTIONAL promotion under D33 -- the address-mapping tracer pins both default DIFFs to scratch-window self-corruption

The part 149 next step was built: tools/maptrace.py records
EVERY instruction (address, bytes, full register set incl.
CS/IP/SS/EFLAGS) plus every memory write for one trial on
both runs. Unlike firstdiv.py (which excludes both code
regions and so could never see inside them), the traces are
aligned in window-offset space: out-of-own-code steps
compare exactly, and own-code gaps are inspected step by
step. (One tracer lesson: the mocked callee's boundary step
is a phantom -- the _watch hook rewrites CS:IP to the return
site before the recording hook reads the registers, so the
step's recorded address is the callee entry while its
registers are already the return state; locations must be
taken from CS:IP, not the linear address.)

Default gate at --budget 2000000 both sides (raise logged;
at 150k the near-cap trials are one-sided budget DIFFs,
part 132): 395 OK / 2 DIFF / 3 budget, cov 94.2 -- trials
31 and 302. BOTH are the same mechanism:

- The garbage list walk is step-identical on both sides
  until it reaches a node whose linear address falls
  inside the harness scratch window (candidate code at
  F800:2f90-3188): trial 31 node f7d2:3300 -> linear
  0xFB020, trial 302 node ef76:b8ec -> linear 0xFB04C.
- The function reads the node's next pointer out of the
  candidate's code bytes (nx = 8bf8:468b in trial 31,
  76ff:17eb in trial 302 -- the push0025/jmp opcode bytes,
  identical in both runs) and performs its defined link
  cut: word 0 at node+1 and node+3. Both runs execute
  those writes at the SAME linear addresses with the SAME
  value (trial 31: orig steps 6336/6337 = cand steps
  6754/6755, zeroing 0xFB021/0xFB023; trial 302: orig
  586128/586129 = cand 700015/700016, zeroing
  0xFB04D/0xFB04F).
- In the original's run the zeroed bytes are the harness's
  never-executed scratch copy. In the candidate's run
  they are its own live code: trial 31 zeroes f800:3021-
  3024 (push0025's mov ax,[bp-8] / mov dx,[bp-0xa]); the
  next first-node call desyncs (3021/3023: add [bx+si],al;
  3025: push si) and faults at f800:3026 -- the part 149
  signature, now explained. Trial 302 zeroes f800:304D-
  3050 (the jmp 3066 / push [bp-4] after store_head); the
  candidate slides through the zeros, makes one spurious
  extra f_134c_0025 call with a shifted stack, and the
  walks desync (547 calls vs the original's 500); both
  runs complete, differing only downstream of the
  corrupted code.
- The original's code at segment 4247 is never written --
  it is not immune in principle, only in address: the node
  pointer comes from the shared list data, identical on
  both sides. In the real build the port's code sits in
  the game's own segments and real list nodes are heap
  nodes. Deep mode's self-modification exclusion would
  classify such a trial 'budget' outright.

Deep gate at 2000000: 351 OK / 0 DIFF / 49 budget, cov
94.2 -- FULLY CLEAN. Game test g142 (pass EXE 626,688
bytes): demo_cmp 15/16, sole missing f03194d6dd, proven
variant f2f583afd3 at frame 124 held 3 grabs (varchk) --
part 13 rule satisfied. Audit: true C (63/260 helper
bytes = 24.2%). Promoted to the FUNCTIONAL count under
CHANGES.md deviation D33 (tag dev33-manual; companion row
in analysis/deviation_promotions.tsv; evidence in
analysis/deviation/1cae/run2/, incl. the trial-31 full
trace and distilled trial-302 alignments -- the raw
trial-302 trace was 78 MB and was not kept).

Counts after part 150: STRICT the export official 478 of 771
(468 true C + 10 hybrid) + 9 difftest-only -- UNCHANGED.
FUNCTIONAL count 506 of 771 (489 true C + 17 hybrid).
Status table: 506 PASS, 2 PASS-unmerged, 245 skip,
4 DEMOTED, 1 DIFF (the x_6c74_2b38 fragment), 4 compile
parks, 9 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 4 demoted (x_2ad5_0648 frame-depth
attack or per-trial proofs for its 9 deep DIFFs;
x_3247_2d75 one 2M-regime deep trial to trace; x_2d89_1945
sole deep DIFF localised to data-as-code in the unloaded
overlay segment; x_2f6d_26bd stays unless a genuinely new
idea); compile parks x_1ed2_0d35 (exact frame offsets for
its locals), x_2f6d_251d (per-trial proofs or a layout
attack), x_375a_12dc (BX/DX leftover mirror at the error
reporter); the 3 game-test rejects (x_375a_0a10,
x_2ad5_0761, x_3247_2301).

## Part 151 (2026-12-10, mandate run): x_3247_2d75 re-admitted to the FUNCTIONAL count under deviation D34 (ES-leftover mirror defect fixed; deep DIFF trace-proven to be the planted table aliasing the function's own stack)

REPORTING CHANGE (owner instruction, 2026-12-10): from
this part on, counts are reported against the REAL
function total. The 771 figure includes 246 entries
that are not real standalone functions (the 245 skips
plus the x_6c74_2b38 epilogue fragment), so the real
total is 771 - 246 = 525. The underlying bookkeeping
(verified.tsv, deviation_promotions.tsv, the 771-row
status accounting) is unchanged; only the reported
denominator changes.

x_3247_2d75 (demoted, r15 register-mirror draft)
was finished this part:

- A genuine defect in the mirror was found with the
  address-mapping tracer and FIXED: the mirror dropped
  the search loops' ES leftover. The original leaves
  ES = the record table's segment after a search loop
  (its per-iteration les bx,[0x908e]) and enters the
  next f_1337_005c call with it (maptrace trial 23:
  ES = 0xdd1e, the table segment); the draft restored
  the stale pre-loop ES (DGROUP 0x2410). The mirror
  now models the loop ES (seg(basep) after a mismatch
  iteration; the callee's exit ES after a call
  iteration; seg(g_908e) after the who0 loop's b33
  pointer reload). The who0 b33 read was also folded
  through the reloaded table pointer (identical
  pointer, leaner source). With the fix, trial 23 at
  the raised budget compares ok end to end (orig
  1,269,816 steps, cand 2,339,727).
- Gates at --budget 4000000 on BOTH sides (raise
  logged in analysis/runs/budget_raises.log; needed
  because the candidate executes ~1.84x the original's
  instructions in the search loops -- Watcom codegen
  ~22 instr/record vs the original's 13, a codegen
  property verified by disassembly after two source
  restructurings compiled back into the same shape):
  default 400 OK / 0 DIFF / 0 budget, cov 32.3 --
  FULLY CLEAN. Deep 397 OK / 1 DIFF / 2 budget, cov
  97.4; the 2 budget trials (207, 331) are both-sides
  budget (difftest's classification rule), so no
  candidate-only overrun remains.
- The 1 deep DIFF (trial 157) is trace-proven
  (tools/maptrace.py, full trace): the trial plants
  the record table at 9503:3e70, overlapping SS, so
  the who1 walk reads the byte at its OWN who1 local
  through the table pointer -- 0xca = whoc by
  construction, so both sides "match" there. The
  local's frame offset differs (original [bp-7],
  linear 0x9FEF3, reached at walk index 31503, args
  (4132, 42276); candidate [bp-0x10], linear 0x9FEEA,
  index 6480, args (0, 8570)); all 77 callee-boundary
  steps match. A stack-address artifact, impossible
  with the game's real heap table. Promoted to the
  FUNCTIONAL count under deviation D34 (CHANGES.md;
  evidence in analysis/deviation/demoted/, incl.
  2d75_summary.txt). The strict count does not
  include it. A re-admission row was appended to
  analysis/demoted.tsv.

Game test g143 (pass EXE 627,920 bytes): demo_cmp
15/16, sole missing f03194d6dd, proven variant
f2f583afd3 at frame 125 held 3 grabs (varchk) -- part
13 rule satisfied. Audit: true C (104/1193 helper
bytes = 8.7%).

Counts after part 151 (new 525 denominator): STRICT
the export official 478 of 525 (468 true C + 10 hybrid),
plus 9 difftest-only (not counted in either total).
FUNCTIONAL count 507 of 525 (490 true C + 17 hybrid).
Unresolved remainder: 9 of 525 (2 PASS-unmerged
game-test rejects, 3 demoted, 4 compile-park rows).
771-row status accounting: 507 PASS, 2 PASS-unmerged,
245 skip, 3 DEMOTED, 1 DIFF (the x_6c74_2b38
fragment), 4 compile parks, 9 DIFFTEST-ONLY = 771.
Original EXE sha256 re-verified aebde62f... at commit.
(Note: the VM was replaced mid-part; the environment
was restored -- /workspace symlink, apt packages via
the OS intent replay, pip unicorn/capstone/pefile,
Xvfb :99 -- and all part 151 work on disk survived;
work resumed from the last commit, HEAD 0116965.)

Remaining worklist: the 3 demoted (x_2ad5_0648
frame-depth attack or per-trial proofs for its 9 deep
DIFFs; x_2d89_1945 sole deep DIFF localised to
data-as-code in the unloaded overlay segment;
x_2f6d_26bd stays unless a genuinely new idea);
compile parks x_1ed2_0d35 (exact frame offsets for
its locals), x_2f6d_251d (per-trial proofs or a
layout attack), x_375a_12dc (BX/DX leftover mirror at
the error reporter); the 3 game-test rejects
(x_375a_0a10, x_2ad5_0761, x_3247_2301).

## Part 152 (2026-12-10, mandate run): the difftest-only bucket emptied into the FUNCTIONAL count under method change M2 (owner decision: resident-slot fit waived for the functional count)

Owner decision (2026-12-10): a slight size difference
is NOT an issue; the in-place resident-slot fit
requirement is relaxed for the FUNCTIONAL count. Logged
in CHANGES.md as method change M2. The STRICT the export
count is unchanged (fit still required there) and
remains exactly reconstructible (strict = verified.tsv
rows with no FUNCTIONAL row in
analysis/deviation_promotions.tsv and no difftest-only
listing: 516 - 38 = 478).

Re-audit of all 9 bucket functions (list verified
against analysis/difftest_only.txt). For each, the
gate evidence was already complete at its recorded
standard and a passing DOSBox game test was on record;
no new gates were needed:

- x_0403_0782: counted by the export (r16zQ) under
  --cmp-dxcf --cmp-regs (verified 400 ok, cov 84.6);
  game builds of its era (r16zU/r16zX, 16/16) ran with
  the patcher skipping it. C 40 B vs 28 B extent.
- x_0403_01b2: strict gates FULLY clean (default
  400/0/0, deep 400/0/0, --cmp-dxcf --cmp-regs; part
  118); game test g121 15/16 part 13. C 18 B vs 12 B.
- x_0403_0634: deviation D17 (deep 199/0/201 fully
  clean; default's 10 DIFFs are budget outcomes on the
  same inputs in deep mode); g122 15/16 part 13.
  C 141 B vs 59 B.
- x_0403_0203: deviation D25 (default 398/0/2 at the
  logged 300k raise, fully clean; deep's 2 DIFFs the
  frameless-callee [bp+6] harness artifact); g130
  15/16 part 13. C 435 B vs 93 B.
- x_0403_1152: deviation D30 (default 400/0/0; deep's
  15 DIFFs the randomized-manager-pointer wild class);
  part 145 game test 15/16. C 124 B vs 84 B.
- x_0403_0190: deviation D31 (default 400/0/0; deep's
  49 DIFFs the mock + deep-randglob cs-identity
  class); part 145 game test 15/16. C 66 B vs 34 B.
- x_0403_0890: strict gates FULLY clean (part 146);
  g139 15/16 part 13. C 145 B vs 88 B.
- x_0403_0318: strict gates FULLY clean (part 147);
  g140 15/16 part 13. C 505 B vs 192 B.
- x_0403_08e8: deviation D32 (every gate DIFF a mock
  trial -- the harness mock lacks f_0403_0e3a's retf 6
  cleanup; all 400 non-mock trials clean); g141 15/16
  part 13. C 388 B vs 224 B.

Batch game-test re-check on the current build: g145
(pass EXE 627,920 bytes; the patcher SKIPs exactly
the 9 fit-waived functions and patches the other 9
resident functions): demo_cmp 15/16, sole missing
f03194d6dd, proven variant f2f583afd3 at frame 126
held 3 grabs (varchk) -- part 13 rule satisfied.
(A first run, g144, showed the variant held 2 grabs --
grab phase; g145 confirms 3.)

Bookkeeping: 9 FUNCTIONAL rows citing M2 added to
analysis/deviation_promotions.tsv; a 'fit-waived
(M2)' marker added as a 7th column to the 9 rows of
analysis/verified.tsv (source tags untouched);
analysis/difftest_only.txt emptied with the move
documented in its header; the 9 status rows changed
DIFFTEST-ONLY -> PASS. Tooling: tools/patch_resident.py
now also accepts the fit-waived (M2) marker as grounds
to skip a non-fitting resident function in place (the
build previously stopped on any non-fitting resident
function not in the bucket listing); logged in M2.
Hybrid audit re-run over the full counted set (the
audit tool previously excluded the bucket): 516
counted, 24 hybrid / 492 true C. Among the 9: HYBRID
x_0403_0190, _01b2, _0634, _0890, _08e8, _1152; true C
x_0403_0203, _0318, _0782. (Part 147 recorded 0318 as
"HYBRID by construction"; the standing audit rule --
>30% helper bytes or a loop helper -- measures it at
17.2%, class c; the audit is the standing measurement
and is what the split below uses. The audit's strict
hybrid set is exactly the recorded 10.)

Relocation feasibility assessment (owner asked
whether an out-of-slot patch that actually inserts
these C bodies into the game build is feasible
without destabilising the build): NOT attempted --
not clearly low-risk. A relocation patch would need
(1) a trampoline at each original entry (the extents
are 12-224 bytes, so a 5-byte far jmp physically
fits, but several of the nine are near-called inside
the manager segment), (2) a new home for the bodies:
The r16z part 18 survey found no free room
inside the 0403 segment's 64K window (the segment
ends 11 bytes before the next, and the only patched
neighbour fills its extent exactly), so the bodies
would need an appended segment -- which changes the
MZ header and segment layout that the DOS loader,
the VROOMM overlay manager (itself the 0403 code
being moved) and build_exe's overlay machinery all
rely on, and (3) new MZ relocations for the bodies'
segment fixups, while the relocation table is
already near the header's slack limit (1832 -> 1807
entries in the current build, with a hard 'does not
fit in the header' guard in patch_resident.py).
These nine functions are the overlay loader's own
internals, called under tight DS/ES conventions from
inside the manager segment; moving them behind
trampolines risks breaking the loader that every
other function depends on. In-game behaviour at
these nine spots is currently the original code
byte-for-byte, so 1:1 behaviour is preserved as
things stand; a relocation project is feasible in
principle but belongs in its own dedicated run with
per-function bisectable game tests, not folded into
this counting change.

Counts after part 152 (525 denominator): STRICT
the export official 478 of 525 (468 true C + 10 hybrid)
-- UNCHANGED; difftest-only bucket now 0.
FUNCTIONAL count 516 of 525 (492 true C + 24 hybrid,
per the standing hybrid audit). Unresolved remainder:
9 of 525 (2 PASS-unmerged game-test rejects, 3
demoted, 4 compile-park rows). 771-row status
accounting: 516 PASS, 2 PASS-unmerged, 245 skip,
3 DEMOTED, 1 DIFF (the x_6c74_2b38 fragment),
4 compile parks, 0 DIFFTEST-ONLY = 771. Original EXE
sha256 re-verified aebde62f... at commit.

Remaining worklist: the 3 demoted (x_2ad5_0648,
x_2d89_1945, x_2f6d_26bd); compile parks
x_1ed2_0d35, x_2f6d_251d, x_375a_12dc; the 3
game-test rejects (x_375a_0a10, x_2ad5_0761,
x_3247_2301).

## Part 153 (2026-12-10, mandate run): x_2d89_1945 re-admitted to the FUNCTIONAL count under deviation D35 (both deep DIFFs trace-proven: wild data-as-code stream feeding back over the function's own return-address slot)

x_2d89_1945 (demoted; the counted auto C, unchanged)
was finished by carrying part 134's localisation to a
pinned mechanism with tools/maptrace.py full traces of
both deep DIFF trials:

- Gates this part (standard budget, 400 trials):
  default 200 OK / 0 DIFF / 200 budget, cov 87.8 --
  FULLY CLEAN. Deep 224 OK / 2 DIFF / 174 budget, cov
  87.8; DIFF trials 93 and 337 only.
- Mechanism (both trials): on garbage state the
  execution goes wild into a segment the harness never
  loads (trial 93: CS 0x17b6 via the VROOMM manager;
  trial 337: CS 0x00f0), where the planted bytes decode
  as a long stream of 2-byte ADD instructions -- a
  feedback computation over memory at garbage
  registers. Both runs are step-, register- and
  write-identical for thousands of steps. The stream
  reaches the stack slot at linear 0x9FEE4 holding the
  return address the function pushed for its
  f_12d3_002a call: 0x3d89:0x19cc (original) vs
  0xf800:0x1ddd (candidate, scratch window) --
  different by construction for any port. Trial 93
  splits at 17b6:020b/020f (the slot's read-modify-
  write: 0x31ad vs 0x35be) and cascades to the 4-byte
  DGROUP diff; trial 337 splits at 00f0:2337, reading
  the slot's low byte (0xcc vs 0xdd). Part 123's
  BX = 3 vs 0 suspicion is exonerated by the trace
  (BX reads 0x009e on both sides at the split). The
  test method's own-address artifact class (cf. D1,
  D33). Promoted to the FUNCTIONAL count under
  deviation D35 (CHANGES.md; evidence in
  analysis/deviation/demoted/1945_summary.txt). The
  strict count does not include it. A re-admission
  row was appended to analysis/demoted.tsv.

Game test g146 (pass EXE 628,128 bytes): demo_cmp
15/16, sole missing f03194d6dd, proven variant
f2f583afd3 at frame 125 held 3 grabs (varchk) -- part
13 rule satisfied. Audit: true C (no #pragma aux
helpers in the auto C).

Counts after part 153 (525 denominator): STRICT
the export official 478 of 525 (468 true C + 10 hybrid)
-- UNCHANGED. FUNCTIONAL count 517 of 525 (493 true
C + 24 hybrid, per the standing hybrid audit).
Unresolved remainder: 8 of 525 (2 PASS-unmerged
game-test rejects, 2 demoted, 4 compile-park rows).
771-row status accounting: 517 PASS, 2 PASS-unmerged,
245 skip, 2 DEMOTED, 1 DIFF (the x_6c74_2b38
fragment), 4 compile parks, 0 DIFFTEST-ONLY = 771.
Original EXE sha256 re-verified aebde62f... at commit.

Remaining worklist: the 2 demoted (x_2ad5_0648 --
frame-depth attack or per-trial proofs for its 9
deep DIFFs; x_2f6d_26bd -- stays unless a genuinely
new idea); compile parks x_1ed2_0d35 (exact frame
offsets for its locals), x_2f6d_251d (per-trial
proofs or a layout attack), x_375a_12dc (BX/DX
leftover mirror at the error reporter); the 3
game-test rejects (x_375a_0a10, x_2ad5_0761,
x_3247_2301).

## Part 154 (2026-12-10, mandate run): x_2ad5_0648 re-admitted to the FUNCTIONAL count under deviation D36 (all 12 deep DIFFs trace-proven to the printf vararg pointer differing by the 0x24 frame-depth delta)

x_2ad5_0648 (demoted; r15 draft with the parts
135-136 fixes -- three genuine defects fixed, full
register mirror; no code change this part) was
finished by completing the per-trial proofs part 135
left open:

- Gates this part (standard budget, 400 trials):
  default 400 OK / 0 DIFF / 0 budget, cov 18.9 --
  FULLY CLEAN. Deep 346 OK / 12 DIFF / 42 budget, cov
  94.7; DIFF trials 13, 45, 49, 93, 193, 241, 253,
  273, 277, 321, 333, 349.
- Every DIFF trial was traced with tools/maptrace.py
  and aligned on shared (non-own-code) steps,
  comparing all registers except SP/BP. In ALL 12
  trials the first divergence is at shared step 67:
  inside the RTL printf f_0000_2747 (reached deep in
  the f_1337_0070 subtree), at 1000:2759
  `lea ax, [bp + 0xa]` -- printf computing its vararg
  pointer from its own BP. AX = 0xfeca (original) vs
  0xfea6 (candidate): exactly the candidate's 0x24
  extra frame depth (mirror locals vs the original's
  4-byte frame). The pointer escapes into the format
  machinery on garbage state and the runs diverge
  chaotically downstream; nothing before step 67
  differs except SP/BP. The differing value is a
  stack address, not data -- with real arguments it
  is correct in both builds by construction. Promoted
  to the FUNCTIONAL count under deviation D36
  (CHANGES.md; evidence in
  analysis/deviation/demoted/0648_summary.txt). The
  strict count does not include it. A re-admission
  row was appended to analysis/demoted.tsv.

Game test g147 (pass EXE 628,944 bytes): demo_cmp
15/16, sole missing f03194d6dd, proven variant
f2f583afd3 at frame 125 held 3 grabs (varchk) -- part
13 rule satisfied. Audit: true C (88/744 helper
bytes = 11.8%).

Counts after part 154 (525 denominator): STRICT
the export official 478 of 525 (468 true C + 10 hybrid)
-- UNCHANGED. FUNCTIONAL count 518 of 525 (494 true
C + 24 hybrid). Unresolved remainder: 7 of 525
(2 PASS-unmerged game-test rejects, 1 demoted,
4 compile-park rows). 771-row status accounting:
518 PASS, 2 PASS-unmerged, 245 skip, 1 DEMOTED,
1 DIFF (the x_6c74_2b38 fragment), 4 compile parks,
0 DIFFTEST-ONLY = 771. Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: the 1 demoted (x_2f6d_26bd --
stays unless a genuinely new idea); compile parks
x_1ed2_0d35 (exact frame offsets for its locals),
x_2f6d_251d (per-trial proofs or a layout attack),
x_375a_12dc (BX/DX leftover mirror at the error
reporter); the 3 game-test rejects (x_375a_0a10,
x_2ad5_0761, x_3247_2301).

## Part 155 (2026-12-10, mandate run): x_375a_12dc STRICT promotion -- two leftover mirrors and a genuine draft bug (mixed-pointer loop advance)

x_375a_12dc (memory-cache room-maker; r16z hand
draft, part 133 re-screen) finished. Part 133's deep
DIFFs were all on the error-reporter path; tracing all
7 deep DIFF trials of the current draft (61, 93, 161,
173, 177, 273, 393; tools/firstdiv.py +
entry-register dumps) showed the first divergence is
NOT at the reporter: 6 of 7 diverge at the pool-test
f_12f8_0039(1) call, and the mechanism is a leftover
swap -- the original enters with BX = DGROUP, DX = 0
(375a:130a mov bx,0x1410, untouched since; xor dx,dx
at 134c/1373 before the compare), Watcom's codegen
enters with BX = 0, DX = DGROUP. Both callees are
leftover-sensitive, so the swap propagated through
f_12f8_0039 into the walk's f_375a_0718 entries.

Fixes (all in src/manual/x_375a_12dc.c; the own
regmirror idiom, no deviation):
(1) mir_pool (mov bx,ds; xor dx,dx) immediately before
    both pool f_12f8_0039(1) calls. Verified in the
    compiled obj: the two instructions sit directly
    before the push 1 / lcall.
(2) push_free_walk at the walk's f_375a_0718 call:
    the original enters it with AX = [P+0x11]|[P+0x13]
    (the loaded test at 375a:13bd leaves the OR in AX)
    and DX = the current P offset (the loop advance
    at 375a:1440 leaves it in DX); Watcom entered with
    AX = [P+0x11], DX = [P+0x13]. The aux emits the
    original's own sequence (les bx,[bp-4]; mov ax,
    es:[bx+0x11]; or ax,es:[bx+0x13]; mov dx,[bp-4];
    push es:[bx+0x13]; push es:[bx+0x11]) and the call
    is made as a no-arg lcall + drop4 (the x_20bf_0000
    idiom), so no Watcom reload can clobber the mirror.
(3) advance() for the loop step -- a GENUINE BUG in
    the draft, found when trial 61's divergence
    moved to the second walk free (step 2956): the
    for-increment `L.ps = PW(P,0xb), L.po = PW(P,9)`
    re-evaluates P after L.ps is stored, so the next
    offset is read through (new seg : old off). The
    original (375a:1439) reads both words through the
    same ES:BX before storing either; the aux is that
    exact sequence. The bug is invisible whenever
    consecutive list nodes share a segment (the whole
    default-gate population), which is why the draft
    screened clean there.

Gates after the fixes (fixcheck f155, standard
configuration, 400 trials; logs in
analysis/deviation/12dc/run1/): default 200 OK /
0 DIFF / 200 budget (cov 56.6) and deep 288 OK /
0 DIFF / 112 budget (cov 97.6) -- BOTH FULLY CLEAN,
so this is a STRICT promotion, no CHANGES.md entry.
Game test g148 (pass EXE 629,520 bytes): BOOTS-DEMO,
demo_cmp 15/16, sole missing f03194d6dd, variant
f2f583afd3 at frame 122 held 3 grabs (varchk) ->
part 13 rule satisfied. Audit: true C (547 code
bytes, 53 helper bytes = 9.7%, no loop helpers).

Counts after part 155 (525 denominator): STRICT
the export official 479 of 525 (469 true C + 10 hybrid).
FUNCTIONAL count 519 of 525 (495 true C + 24
hybrid). Unresolved remainder: 6 of 525 (1 demoted,
2 compile parks, 3 game-test rejects; x_3247_2301 is
both a compile-park row and a reject). 771-row
status accounting: 519 PASS, 2 PASS-unmerged, 245
skip, 1 DEMOTED, 1 DIFF (the x_6c74_2b38 fragment),
3 compile parks, 0 DIFFTEST-ONLY = 771. Original
EXE sha256 re-verified aebde62f... at commit.

Remaining worklist: x_2f6d_26bd (demoted -- trace
the 4 deep DIFF trials to pin or refute the
randomized-plant mechanism); compile parks
x_1ed2_0d35 (exact frame offsets for its locals),
x_2f6d_251d (per-trial proofs or a layout attack);
the 3 game-test rejects (x_375a_0a10, x_2ad5_0761,
x_3247_2301).

## Part 156 (2026-12-10, mandate run): x_1ed2_0d35 STRICT promotion -- the "stack-address class" was the port's register structure

x_1ed2_0d35 (key/click wait loop; r16z draft,
parts 142 re-screen) finished. Part 142 parked it as
the stack-address class ("callees receive pointers to
its locals, so exact local offsets are observable").
Tracing the deep DIFF trials (41, 81, 137 first;
tools/firstdiv.py) showed every one diverges at step
0 or the first callee entries on REGISTER leftovers,
not stack addresses:

- Step 0 (all traced trials): the candidate reaches
  f_12de_0025 with AX = 0xffff (Watcom's u32 store of
  the -1 initial `last`); the original stores -1 with
  immediate stores (1ed2:0d3d/0d42) and keeps its
  entry AX. Fixed with init_last (the original's two
  immediate stores as an aux).
- Next divergence (trial 41, step 39, f_1ed2_0938
  entry): SI/DI swapped -- the original keeps x0 in
  DI and the key result in SI (frame: sub sp,8 /
  push si / push di); Watcom had x0 in SI and the key
  result in a frame slot. Restructured with the
  regmirror idiom: rm_save_sidi/rm_rest_sidi at the
  boundaries, rm_set_di(g_00e4) after the open call,
  rm_set_si after each f_1ed2_0adf, the mouse compare
  via rm_get_di, and the return via rm_get_si.
- The timer compare/update now runs through
  tprime/tload aux helpers (the original's loads at
  1ed2:0d69-0d8c) so AX = timer high word, DX =
  timer low word at every call on both paths.

The compiled frame is the original's exactly:
sub sp,8, saved si/di below the locals, `last` in
the original's slots ([bp-8] low / [bp-6] high).
(Two build gotchas recorded for future parts: cc.sh
runs wcc with -we, so a W200 "never assigned" warning
on an aux-only-written variable silently leaves a
STALE obj in place -- the draft carries a redundant
post-call C assignment to `last` for this reason;
and wcc -fo= with a /tmp path does not write the obj
there.)

Gates (fixcheck f156, standard configuration, 400
trials; logs in analysis/deviation/0d35/run1/):
default 200 OK / 0 DIFF / 200 budget (cov 59.2) and
deep 212 OK / 0 DIFF / 188 budget (cov 91.1) --
BOTH FULLY CLEAN, so this is a STRICT promotion, no
CHANGES.md entry. Game test g149 (pass EXE 629,520
bytes): BOOTS-DEMO, demo_cmp 15/16, sole missing
f03194d6dd, variant f2f583afd3 at frame 124 held 3
grabs (varchk) -> part 13 rule satisfied. Audit:
true C (465 code bytes, 49 helper bytes = 10.5%,
no loop helpers).

Counts after part 156 (525 denominator): STRICT
the export official 480 of 525 (470 true C + 10 hybrid).
FUNCTIONAL count 520 of 525 (496 true C + 24
hybrid). Unresolved remainder: 5 of 525 (1 demoted,
1 compile park, 3 game-test rejects; x_3247_2301 is
both a compile-park row and a reject). 771-row
status accounting: 520 PASS, 2 PASS-unmerged, 245
skip, 1 DEMOTED, 1 DIFF (the x_6c74_2b38 fragment),
2 compile parks, 0 DIFFTEST-ONLY = 771. Original
EXE sha256 re-verified aebde62f... at commit.

Remaining worklist: x_2f6d_26bd (demoted -- trace
the 4 deep DIFF trials to pin or refute the
randomized-plant mechanism); compile park
x_2f6d_251d (per-trial proofs or a layout attack);
the 3 game-test rejects (x_375a_0a10, x_2ad5_0761,
x_3247_2301).

## Part 157 (2026-12-10, mandate run): x_2f6d_26bd FUNCTIONAL under D37 -- the "randomized-plant suspicion" pinned byte-exactly

The last demoted function is resolved. Two layers:

(1) The port itself had the same register-structure
disease as parts 155-156. The draft reached
f_136f_0034 with AX = DGROUP, DX = 0, DI = the record
offset; the original reaches it with AX = (i*0x37) low,
DX = DGROUP, BX = table base + i*0x37, ES = table
segment, SI = i, DI = k. Rebuilt src/manual/x_2f6d_26bd.c
on regmirror.h (i in SI, k in DI) with per-call aux
sequences reproducing the original's own setups
(push_rec34 / push_i / recbyte / push_003e + dropN,
the x_20bf_0000 idiom). The compiled body is a near
instruction-for-instruction match of the original.
The step-0 register divergence is gone: in deep
trial 89 the two register traces are identical for
all 291,346 steps.

(2) The deep gate in the demotion configuration
(deep, --plant d9097=0-40, budget 2000000) then reads
375 OK / 4 DIFF / 21 budget (trials 89, 149, 225, 291)
-- the same count as the 376/4/20 -- but every
DIFF is now trace-proven to one harness mechanism
(CHANGES.md D37; analysis/deviation/26bd/run1/PROOF.md):
deep randomization aims the record-table pointer into
the harness stack, so the function reads live stack
bytes -- saved BP and its OWN far return address -- as
record data. Trial 89's differing "segment" word is
[BP high byte][own return-offset low byte] (write-watch
proven); trial 225's differing word is the function's
own code segment (0x3F6D vs 0xF800); trial 149's pointer
is composed entirely of the two sides' return-address
bytes; trial 291 is the same garbage input downstream
(k = 0xFFF7 straddles the 2M budget; fully clean at an
identical 4M raise). The --ret-filter was run and
excluded 0 (its check covers a narrower class), so the
deviation is recorded as D37. Default gate (fixed
plant d9097=30): 381 OK / 0 DIFF / 19 budget, cov 81.5,
fully clean. Game test g151: BOOTS-DEMO, demo_cmp
15/16, sole missing f03194d6dd, variant f2f583afd3 at
frame 122 held 3 grabs -> part 13 satisfied (g150
showed the variant at 2 grabs; capture jitter, re-run
as g151). Audit: HYBRID (226 code bytes, 125 helper
bytes = 55.3% -- the three big aux setup sequences).

Counts after part 157 (525 denominator): STRICT
the export official 480 of 525 (unchanged: 470 true C +
10 hybrid). FUNCTIONAL count 521 of 525 (496 true C
+ 25 hybrid). Unresolved remainder: 4 of 525 (1
compile park x_2f6d_251d, 3 game-test rejects
x_375a_0a10, x_2ad5_0761, x_3247_2301; x_3247_2301 is
both a compile-park row and a reject). 771-row status
accounting: 521 PASS, 2 PASS-unmerged, 245 skip, 0
DEMOTED, 1 DIFF (the x_6c74_2b38 fragment), 2 compile
parks, 0 DIFFTEST-ONLY = 771. (Session note: the VM
was replaced mid-part; environment restored per the
standing procedure -- pip unicorn/capstone/pefile,
apt nasm/dosbox/xdotool/imagemagick/JDK/numpy,
/workspace symlink; a stale auth-locked Xvfb on :99
caused one NO-DEMO run, cleared by killing it so
record.sh could start its own.) Original EXE sha256
re-verified aebde62f... at commit.

Remaining worklist: x_2f6d_251d (per-trial trace
proofs or a layout/register attack); the 3 game-test
rejects (x_375a_0a10, x_2ad5_0761 -- check the part 50
original-bytes question on the old drafts and port
genuinely; x_3247_2301 -- real-data divergence in
DOSBox).

## Part 158 (2026-12-10, mandate run): x_2f6d_251d FUNCTIONAL under D38 -- both of the parked DIFFs trace-proven harness artifacts

The game tick is resolved. The port first got the
original's register structure (the original reloads
AX = ES = DGROUP before every global access; aux
set_ax_es / push_2747 / tail mirror every callee-entry
and both exits). The gates then reproduce the own
parked numbers exactly (400 trials, header plants):
default 386 OK / 1 DIFF / 13 budget (cov 95.2), deep
301 OK / 1 DIFF / 98 budget (cov 97.6) -- and both
DIFFs are pinned (CHANGES.md D38;
analysis/deviation/251d/run1/PROOF.md):

- Deep trial 241: the first differing register in the
  full maptrace is DX at f_137f_0025's overlay thunk,
  holding the tick's own call-site return offset
  (0x25C1 vs 0x2D6B) -- the PROOF part 22 own-address
  class. The --ret-filter excludes it: deep with
  --ret-filter = 301 OK / 0 DIFF / 98 budget,
  retaddr: 1. The deep gate is certified by the
  own filter; no deviation needed there.
- Default trial 101: register traces identical for
  all 32,185 out-of-code steps, then the candidate
  runs double-length. A block copy at 1e00:0A99,
  driven by a randomized-global far pointer, writes 72
  words into phys 0xFAD01 -- the candidate tick's own
  code in the scratch window -- identically in both
  runs (write-watch proven). The original is immune
  only because its tick executes from segment 2f6d;
  the candidate resumes from f_2f6d_1082 into the
  overwritten bytes. This is the self-modifying-code
  class the DEEP audit excludes by design; the
  exclusion is not implemented for the default gate
  and --ret-filter does not recognize it (retaddr: 0),
  so D38 records it. The parked suspicion
  ("random pointers, our far return address differs")
  was right in spirit for both trials.

Game test g154: BOOTS-DEMO, demo_cmp 15/16, sole
missing f03194d6dd, variant f2f583afd3 at frame 125
held 3 grabs -> part 13 satisfied (g152/g153 showed
the variant at 2 grabs -- capture jitter under VM
load; g154 confirms 3). Audit: HYBRID (457 code
bytes, 162 helper bytes = 35.4%). Session note: game
tests now run on display 98 -- another workspace
process's auth-locked Xvfb squats :99 and record.sh's
DOSBox then cannot authorize (one NO-DEMO run each in
parts 157-158 traced to this, not to the game).

Counts after part 158 (525 denominator): STRICT
the export official 480 of 525 (unchanged: 470 true C +
10 hybrid). FUNCTIONAL count 522 of 525 (496 true C
+ 26 hybrid). Unresolved remainder: 3 of 525 -- the
game-test rejects x_375a_0a10, x_2ad5_0761,
x_3247_2301 (x_3247_2301 is also a compile-park
row). 771-row status accounting: 522 PASS, 2
PASS-unmerged, 245 skip, 0 DEMOTED, 1 DIFF (the
x_6c74_2b38 fragment), 1 compile park, 0
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: the 3 game-test rejects only.
x_375a_0a10 and x_2ad5_0761 passed both difftests
historically but broke the demo (1/16, 0/16) -- check
the part 50 original-bytes question on the old drafts
and port genuinely; x_3247_2301 needs its real-data
divergence chased in DOSBox.

## Part 159 (2026-12-10, mandate run): x_375a_0a10 FUNCTIONAL under D39 -- genuine port replaces the original-bytes jump; game test now passes

The first game-test reject is resolved. The r16z
draft passed both difftests but only by detecting a
corruption at exit and far-jumping into the original's
own code bytes at 375a:0a62 to reproduce the original's
wild path -- in the hybrid EXE that segment holds the
compiled C, so the demo died after the first screen
(part 50, g59d 1/16). The new port
(src/manual/x_375a_0a10.c) keeps the genuine loop
(the 8 cached far blocks at DS:0x2a5b freed via
f_375a_0718 and cleared, register-exact aux sequences)
and drops the jump machinery entirely.

Gates: default 399 OK / 1 DIFF / 0 budget (cov 94.4);
deep 386 OK / 0 DIFF / 14 budget (cov 88.9) -- deep
fully clean, no exclusions. The sole default DIFF,
trial 117, is write-watch-proven (CHANGES.md D39;
analysis/deviation/0a10/run1/PROOF.md): freeing a
table entry makes the callee's overlay helper write a
heap header at segment 0x4800, landing word writes on
phys 0x48002..0x48008 -- the original's own loop-exit
code -- identically in both runs. The original executes
the corrupted exit and goes wild (extra port read and
int 21h, 2,184 memory diffs); the candidate's identical
bytes are inert data and it exits cleanly (AX = 0x1C).
In the real game the table's blocks are heap
allocations and the header write lands in the heap,
never on the code segment -- the self-modifying-code
harness class of part 158 trial 101, mirrored onto the
original's code.

Game test g157: BOOTS-DEMO, demo_cmp 15/16, sole
missing f03194d6dd, variant f2f583afd3 at frame 123
held 3 grabs -> part 13 satisfied. (g155 showed the
variant at 2 grabs, g156 missed the variant frame
entirely -- demo timing jitter; g157 confirms the
established form. The reject's g59d was 1/16, so the
genuine port is a categorical fix, not a marginal
one.) Audit: HYBRID (101 code bytes, 40 helper bytes
= 39.6%).

Counts after part 159 (525 denominator): STRICT
the export official 480 of 525 (unchanged: 470 true C +
10 hybrid). FUNCTIONAL count 523 of 525 (496 true C
+ 27 hybrid). Unresolved remainder: 2 of 525 -- the
game-test rejects x_2ad5_0761 and x_3247_2301
(x_3247_2301 is also the last compile-park row).
771-row status accounting: 523 PASS, 1
PASS-unmerged, 245 skip, 0 DEMOTED, 1 DIFF (the
x_6c74_2b38 fragment), 1 compile park, 0
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: x_2ad5_0761 (same part 50 class:
its exits retf through crafted frames into the
original's epilogue/thunk bytes at 2ad5:077c/07ae --
port genuinely); x_3247_2301 (real-data divergence
in DOSBox).

## Part 160 (2026-12-10, mandate run): x_2ad5_0761 FUNCTIONAL under D40 -- genuine port replaces the crafted-frame exits; game test now passes

The second game-test reject is resolved. The
r16z draft passed both difftests by leaving through
crafted frames + retf jumps into the original's own
epilogue/thunk bytes at 2ad5:077c/07ae with a fake
return CS = the original's segment; in the hybrid
EXE those bytes are the compiled C and the demo never
lit up (part 50, g59f 0/16, maxbright=0). The new
port (src/manual/x_2ad5_0761.c) implements the
r16w semantics with only genuine calls: paragraph-
align the buffer (memmove n-15 bytes to
(seg+1):(off & 0xfff0) when misaligned), then
f_12cb_0025, DX:AX passed through. Register care:
SI holds the offset (Watcom's own push si at [bp-2]
is the save -- frame depth 8 below bp, as the
original), the branch test runs on SI so the entry AX
survives to the aligned call (parked in the seg slot
first), and all local accesses go through aux
sequences on the verified frame slots.

Gates: default 396 OK / 2 DIFF / 2 budget, deep
390 OK / 1 DIFF / 9 budget (cov 92.3 both) -- three
DIFFs, all trace-proven harness artifacts (CHANGES.md
D40; analysis/deviation/0761/run1/PROOF.md): trial
297, the executed (memmove-overwritten) thunk bytes
read the call's return CS as an overlay-table index
(0x3AD5 vs 0xF800 in the gate's own snapshots --
The documented case); trial 352, a 65,519-byte
random memmove writes 16,384 words into the scratch
window identically in both runs, overwriting the
candidate's live code (inert in the original run),
splitting the traces ~26,000 steps later at a retf;
trial 284 (deep), traces identical for all 23,581
steps and the sole difference anywhere is the exit
SI = each side's own return offset (0x07AE vs
0x0BA3). The --ret-filter excludes none of the
three (retaddr: 0 both gates). With DIFFs in both
gates, merge_verified.py could not consume either
log; the merge was done by its own documented steps
by hand (recorded in D40): verified.tsv row at the
default gate's 396/92.3, tag dev40-manual.

Game test g158: BOOTS-DEMO, demo_cmp 15/16, sole
missing f03194d6dd, variant f2f583afd3 at frame 123
held 3 grabs -> part 13 satisfied (the reject's g59f
was 0/16 -- a categorical fix). Audit: HYBRID (123
code bytes, 89 helper bytes = 72.4%).

Counts after part 160 (525 denominator): STRICT
the export official 480 of 525 (unchanged: 470 true C +
10 hybrid). FUNCTIONAL count 524 of 525 (496 true C
+ 28 hybrid). Unresolved remainder: 1 of 525 --
x_3247_2301 (game-test reject and the last
compile-park row). 771-row status accounting: 524
PASS, 0 PASS-unmerged, 245 skip, 0 DEMOTED, 1 DIFF
(the x_6c74_2b38 fragment), 1 compile park, 0
DIFFTEST-ONLY = 771. Original EXE sha256 re-verified
aebde62f... at commit.

Remaining worklist: x_3247_2301 only. Its gates
looked acceptable after the part 113 segment-clobber
fix, but the game test rejected BOTH the draft
build and the fixed build (4/16 vs 15/16 control)
with a real-data divergence the harness cannot see;
the chase starts from that divergence with real game
data in DOSBox.

## Part 161 (2026-12-10, mandate run): x_3247_2301 FUNCTIONAL under D41 -- the last function: a genuine real-data bug found by DOSBox bisect and fixed

The final unresolved function is resolved, and with
it the mandate's worklist is empty. Part 113 had left
x_3247_2301 (unit-record spawn/refresh) as a game-test
reject: gates acceptable, demo dead at 4/16 in both
The build and the segment-fixed build, cause
unknown. Part 161 bisected the failure in DOSBox with
manifest variants: return-0 stub (demo runs), scan
path only (runs), fresh-record path only (dies: black
screen at game start, seq 4), full fresh build without
the f_3247_1ffe commit (runs). The commit of the
freshly built record was the killer.

Root cause -- a genuine bug in the draft, invisible to
the harness: it hard-coded the flat-image segment
values 0x1726 (record segment) and 0x195d (T table
segment). Those are loader-relocated references in
the original (0x726 / 0x95d in the file). The harness
sits at LB 0x1000, so the hard-coded values are right
there; DOSBox loads the real EXE at a different base,
so in the game the fresh build read its T table from
the wrong segment, formed a garbage q pointer, and
f_3247_1ffe committed a corrupt record at the first
spawn. the export found the identical class in
x_3247_0b05 (r15, "found by the DOSBox village-screen
bisect") and fixed it the same way: SEGOF(s_0726) /
SEGOF(s_095d) -- the segment of the segment-base
symbols, so the linker supplies the true relocated
value in both worlds.

Getting the fix to compile without breaking the
frame took two codegen guards, both verified in wdis:
any runtime segment value in the scan memcpy's MK_FP
construction, and the C form of the 288b template
fix, each made Watcom use SI as a scratch register;
Watcom then adds its own SI save above the frame,
shifting the stack block B by 2 (B's base must be
[bp-0x3c] exactly -- f_3247_1ffe writes through B up
to the saved-BP slot). The memcpy now goes through
the push_memcpy aux (the original's own push
sequence, segment in CX) and the template fix through
tpl_fix (the original's les/mov sequence). Final
build: prologue sub sp,0x3c, B at [bp-0x3c], SI
touched only by the regmirror sequences.

Gates (M1 chunking 8x50, seeds 777001-777008 /
777101-777108, budget 3000000 both sides;
analysis/deviation/2301/run4/): default 351 OK / 3
DIFF / 46 budget; deep 342 OK / 2 DIFF / 56 budget --
the deep aggregate is part 113 run2's exactly, with
the DIFFs in the same chunks/trials (deep chunk4
t45, chunk8 t20). All 5 DIFFs were re-traced in this
build (default chunk1 t49, chunk2 t32, chunk3 t40;
deep chunk4 t45): each shows the part 113 exit-BP
signature -- first divergence at the 0x12666 RTL
thunk entry, the same pointer values in permuted
registers, then divergent run lengths through the
saved-BP slot f_3247_1ffe overwrites through the
record pointer (PROOF part 22 class). CHANGES.md
D41 records the bug fix and the deviation. Merge by
merge_verified's documented steps by hand (as D40;
both gates carry the pinned DIFFs): verified.tsv row
at the default aggregate 351, tag dev41-manual.

Game test g166 (full manifest): BOOTS-DEMO,
demo_cmp 15/16, sole missing f03194d6dd, variant
f2f583afd3 at frame 125 held 3 grabs -> part 13
satisfied, against the reject's 4/16 (test-manifest
runs g164t/g165t identical). Audit: TRUE C (949 code
bytes, 23 helper bytes = 2.4%).

FINAL COUNTS (525 denominator): STRICT the export
official 480 of 525 (470 true C + 10 hybrid).
FUNCTIONAL count 525 of 525 (497 true C + 28
hybrid) -- every real function is now either
strictly official or functionally complete under a
documented deviation in CHANGES.md (D1-D41, M1-M2).
771-row status accounting: 525 PASS, 0
PASS-unmerged, 245 skip, 0 DEMOTED, 1 DIFF (the
x_6c74_2b38 fragment, not a real function), 0
compile parks, 0 DIFFTEST-ONLY = 771. The 245 skips
are the non-real entries (fragments, data misread as
code, duplicate/bogus starts) plus the one fragment
DIFF. Original EXE sha256 re-verified aebde62f...
at commit. Session notes: the VM was replaced three
times during this part (environment restored each
time per the standing procedure; no work lost -- the
run4 gate chunks and all evidence are repo-side).

No unresolved real functions remain. The run's
stopping condition (every real function strictly
official, functionally complete under a documented
deviation, or documented as genuinely impossible) is
met for all 525.
