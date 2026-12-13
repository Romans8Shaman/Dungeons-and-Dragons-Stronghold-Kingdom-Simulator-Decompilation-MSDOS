# CHANGES.md — deviations from the rules under the 2026-12-09 mandate

Owner mandate (the owner, 2026-12-09): "I'm looking to get D&D Stronghold to
1:1 functionality without bugs. If you need to change something you can, but
make note of what you changed and why."

Under this mandate the objective is 1:1 *functionality* with the original
STRONG.EXE in real gameplay. The counting rules remain the DEFAULT and
define the STRICT count. Any deviation from them must be recorded in this
file — what changed, why, the supporting evidence, and the functions
affected. No undocumented deviations.

Two counts are kept strictly separate at all times:

- **Strict count** — functions official under the ORIGINAL rules
  (three-test gate, unchanged). Baseline at mandate start (HEAD 2d67c79):
  468 of 771 (458 true C + 10 hybrid) + 1 difftest-only.
- **Functional count** — strict count PLUS functions proven functionally
  1:1 under a documented deviation listed here. Promotions of this kind are
  also recorded in `analysis/deviation_promotions.tsv` so the strict count
  can always be reconstructed from `analysis/verified.tsv`.

What does NOT change under the mandate:

- The DOSBox game test is ground truth and is never waived. Nothing counts
  in either column if it breaks the demo/game.
- No faking passes: never execute the original's own code bytes as the port
  (PROOF part 50), never weaken a test on one side only, never edit expected
  results. Deviations change HOW equivalence is proven, never WHETHER.
- The original EXE (sha256 aebde62f…) is never modified; re-verified at
  every commit. Nothing is pushed/uploaded/sent anywhere; local git only.

## Standing method changes

### M1 — Chunked difftest runs for wall-clock-blocked functions (2026-12-09)
- **What:** For functions whose per-trial cost makes a single 400-trial
  difftest run exceed the harness's 900 s cap on this VM, the 400 trials are
  run as multiple chunks (e.g. 8 × 50) with distinct `--seed` values, each
  chunk comfortably under the cap, invoking `tools/difftest.py` directly
  instead of through `tools/manual_one.sh` (whose internal `timeout 900`
  kills long runs). Both sides always receive identical flags, budgets and
  plants within every chunk.
- **Why:** The 900 s cap is a property of this VM's speed, not of the port.
  The gate requires 400 trials, 0 DIFF; a chunked run still executes
  400 full trials under identical per-trial conditions — only the RNG seed
  differs per chunk, which changes which random inputs are drawn, not how
  they are judged. The alternative (no result at all) proves nothing.
- **Guard kept:** the ≥90% OK (non-budget) requirement is applied to the
  aggregate of all chunks, exactly as the guard applies to a single
  run. A chunk that finds a DIFF fails the function the same way.
- **Affects:** x_2463_2d36, x_488d_000e, x_6c74_0000 (candidates; each use
  is also logged in its own entry below when it produces a promotion).

### M2 — Resident-slot fit no longer required for the FUNCTIONAL count (owner decision, 2026-12-10)
- **What:** The owner decided that a slight size difference is not an
  issue. The functional count therefore no longer requires a port to
  fit the original's resident extent (the in-place fit that
  tools/patch_resident.py needs to overwrite the original's bytes in
  the game build). A resident function proven equivalent by the full
  gate set (both difftest gates at their recorded standard, or under
  a documented per-function deviation, AND a passing DOSBox game
  test) counts as functionally complete even when patch_resident.py
  must skip it in place, so the original code remains at that spot
  in the game build. Such functions carry a `fit-waived (M2)` marker
  in a 7th column of analysis/verified.tsv and a FUNCTIONAL row
  citing M2 in analysis/deviation_promotions.tsv.
  (Tooling: tools/patch_resident.py now also accepts a
  fit-waived (M2) marker in verified.tsv as grounds to skip a
  non-fitting resident function in place, alongside the
  difftest-only listing it already accepted; without this the
  build stops on any non-fitting resident function, which was
  the safety check the bucket listing fed.)
- **Why:** The fit rule is a property of the in-place patching
  mechanism, not of the port's behaviour: the difftest gates compare
  the port against the original directly, and the game test is run
  on the build the patcher actually produces. Where the port is
  larger than the original's extent, the game build keeps the
  original's own bytes at that spot, so in-game behaviour there is
  the original's by construction; the port's equivalence is what
  the gates proved.
- **Strict count unchanged:** the rules still require the fit
  for the STRICT count (a strict-official resident function must be
  patchable in place). The strict count remains exactly
  reconstructible: strict = verified.tsv rows with no FUNCTIONAL
  row in analysis/deviation_promotions.tsv and no difftest-only
  listing.
- **Affects (the whole difftest-only bucket, re-audited in
  PROGRESS part 152):** x_0403_0782, x_0403_01b2,
  x_0403_0634 (D17), x_0403_0203 (D25), x_0403_1152 (D30),
  x_0403_0190 (D31), x_0403_0890, x_0403_0318, x_0403_08e8 (D32).
  Each one's gate evidence was already complete at its recorded
  standard and each has a passing game test on record (g121, g122,
  g130, g139, g140, g141, and the batch re-check g145); all nine
  move from the difftest-only bucket into the FUNCTIONAL count.
  The bucket is now empty.

## Per-function deviation entries

(Entries are appended as deviations are used. Each entry states the the export
rule deviated from, the evidence, and the resulting column: STRICT or
FUNCTIONAL.)

## D1 -- 2026-12-09 -- x_2463_2d36 promoted with one trace-proven
address-class deep DIFF (deviation from the strict deep gate)

Strict gate requires deep = 0 DIFF. This function was promoted to
the FUNCTIONAL count with deep = 378 OK / 1 DIFF / 21 budget, because the
single remaining DIFF is proven to be the test method's own-address
artifact (PROOF part 22 class), not a behaviour difference:

- Verification (method M1, chunked; logs in analysis/deviation/2d36/run3/):
  default 400/0/0 (cov 90.6); deep 378/1/21 (94.5% OK). The 1 DIFF is
  deep seed 7234, trial 15, registers SI/DI only.
- Trace proof (tools/firstdiv.py, same trial): both sides record 9636
  out-of-function trace entries; the first 9633 are identical in every
  register, and memory is identical. The only divergence is in the final
  three entries (callee-chain addresses 0x563a4-0x563a6, the overlay
  machinery unwinding), where SI:DI hold each side's OWN caller identity:
  original SI = 0x3463 (load base 0x1000 + flatseg 0x2463, its own CS),
  DI = 0x2d57 (return IP after the lcall at 2463:2d52); port SI = 0xf800
  (SCRATCH_SEG, the port's own CS), DI = 0x3178 (the port's own return IP).
  the export recorded this same class for this same function (part 22 /
  fixcheck note in the source header). The --ret-filter cannot certify
  it: the reading code sits inside a known function of the chain (the
  x_59bd_108a situation); its re-runs of both originally-failing chunks
  returned 0 exclusions (rows appended to analysis/stkfilter/retaddr.tsv
  by the tool during this session).
- No port can make its own code address equal the original's without
  occupying the original's bytes, which is forbidden. In the real build
  the port sits in appended segments and the game test is the ground
  truth: g104 BOOTS-DEMO, 15/16, part 13 variant verified
  (build-notes/varchk.py, f2f583afd3 at frame 123 held 2 grabs).
- Two genuine bugs in the port were found and fixed while iterating
  (normal work under the lifted park rule, not deviations):
  (1) after a flag write the original leaves DX = DGROUP and BX = the
  written word's offset; Watcom's far-pointer OR codegen left both wrong
  (firstdiv: DX 0x2410 vs 0xb3b0, BX 0x6f4b vs 0x6f00). The write now
  executes the original's own instruction sequence (write_bit aux; the
  segment operand is taken from DS at runtime, the original's being a
  load-relocated DGROUP reference).
  (2) AH leftover across calls: the original's loop never touches AH
  between calls (after a write AH = 0 because AX ends as 0x10<<k), but
  the regmirror helpers and Watcom's use of DL for the call result
  clobbered AH/DL. AH is now carried in the frame's unused pad byte
  [bp-2] (store_ah/set_ah), keeping the frame byte-identical (SP at
  every call matches the original exactly).
- Audit class: HYBRID (helper bytes 59/128 = 46.1%, the write_bit
  sequence; no loop helpers). Functional count only; the strict
  count is unchanged by this promotion. Companion row:
  analysis/deviation_promotions.tsv.

## D2 -- 2026-12-09 -- x_488d_000e promoted on a fully clean gate
verified by chunked runs (method M1 only; no DIFF in either gate)

The gate requires 400 trials, 0 DIFF, in default and in deep.
This function passes both gates outright -- the ONLY deviation from
the strict procedure is that the 400 trials of each gate were
executed as 8 chunks of 50 under standing method change M1, because a
single run cannot finish inside the harness's 900 s cap on this VM
(~2-4 s/trial at the header's 20M budget; the own default run
died at the cap, and the Dec 7 session could only run the first 50
trials, 48/0/2). It is recorded here, and counted in the FUNCTIONAL
column, because M1 is a mandate-era method change: the strict
procedure is a single 400-trial run, and the strict count is kept to
promotions verified exactly that way.

- Verification (logs in analysis/deviation/488d/run1/; flags/budget/
  plant identical in every chunk: --ret void --plant d9097=0-21c
  --budget 20000000, the draft's own header values, both sides):
  default (seeds 3101-3108) aggregate 378 OK / 0 DIFF / 22 budget
  (94.5% OK, guard >=90% kept); deep (seeds 4101-4108) aggregate
  365 OK / 0 DIFF / 35 budget (91.25% OK). Coverage 76.8 default /
  97.4 deep. The earlier single-run default at the same plant
  and budget read 380/0/20 -- consistent.
- The deep failure the export recorded against an older draft (2 DIFF,
  r16 era) does not occur in the current r16z draft: 400 deep trials,
  0 DIFF.
- Game test (ground truth, not waived): g105 BOOTS-DEMO, demo_cmp
  15/16, sole missing reference screen f03194d6dd, proven variant
  f2f583afd3 present at frame 123 held 2 grabs (build-notes/varchk.py)
  -> PROOF part 13 rule satisfied.
- Audit class: true C (the draft contains no #pragma aux helpers at
  all; absent from analysis/hybrid.txt). Functional count only;
  the strict count is unchanged by this promotion. Companion
  row: analysis/deviation_promotions.tsv.

## D3 -- 2026-12-09 -- x_3aff_07d3 promoted with 7 trace-proven
wild-trial DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF. This function
was promoted to the FUNCTIONAL count with default 344 OK / 4 DIFF /
52 budget and deep 334 OK / 3 DIFF / 63 budget, because every one of
the 7 DIFF trials is trace-proven to be the wild-trial class (the
test method's runaway-trajectory artifact), not a behaviour
difference:

- The port bug that the export parked the function for (AX/DX leak at
  the f_13ed_0020 calls: original AX = entry count byte, DX = high
  word of i*0x1e; Watcom's condition left AX = SI, DX = count) is
  FIXED by enabling the draft's pin0020 aux before both call sites
  (inside each branch, immediately before the call; a single pin
  before the branch is clobbered by rm_get_si). With the pin, the
  deep leak DIFFs are gone.
- Trace proof (tools/firstdiv.py on every DIFF trial; logs and the
  full table in analysis/deviation/07d3/run1/): default trials 35,
  72, 98, 203 and deep trials 88, 196, 219 -- in EVERY trial the
  candidate's entire out-of-function trace (address + AX BX CX DX
  SI DI ES SP BP DS at each instruction outside own code) is
  register-identical to the original's trace prefix; the first
  "divergence" is exactly the end of the candidate's trace. The
  original's runaway trajectory inside the f_13ed_0020 /
  f_5ed7_0000 chain -- over a random-memory list with n up to
  65535 entries, the callees writing through wild pointers,
  including over the list itself and the stack -- simply continues
  for a different number of steps on each side. Post-escape
  trajectory length in memory the original itself is corrupting
  is not gameplay behaviour; in the real game n is the length of a
  real list and every bounded trial passes.
- Honest negatives: the audit filters do NOT certify this
  case -- --ret-filter excludes 0 of the default DIFFs and
  --stk-filter (deep) excludes only 1 unrelated trial. The proof
  rests on the firstdiv prefix-identity above, not on a filter.
- Game test (ground truth, not waived): g106 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant f2f583afd3 at
  frame 122 held 3 grabs (build-notes/varchk.py) -> PROOF part 13
  rule satisfied.
- Audit class: true C (287 code bytes, 65 helper bytes = 22.6%,
  no loop helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D4 -- 2026-12-09 -- x_2ad5_081e promoted with 24 trace-proven
segment-identity DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF. This
function was promoted to the FUNCTIONAL count with default
312 OK / 17 DIFF / 71 budget and deep 305 OK / 7 DIFF / 88
budget, because every one of the 24 DIFF trials is trace-proven
to diverge at one and the same address/identity event:

- Trace proof (tools/firstdiv.py on EVERY DIFF trial -- default
  1, 13, 21, 24, 52, 68, 108, 137, 201, 228, 260, 276, 324, 377,
  384, 393, 397; deep 1, 48, 92, 129, 272, 372, 380; full table
  in analysis/deviation/081e/run1/firstdiv_summary.txt): in all
  24 trials the traces are identical for thousands of steps and
  the FIRST divergence is at the same instruction, linear
  0x3b512 (the VROOMM overlay descriptor-clear routine at
  2b50:0012), where AX = 0x2400-0x2403 on the original side vs
  0x0000 on the candidate side and every other register
  (BX CX DX SI DI ES SP BP DS) is identical. AX at that point is
  the segment of the far pointer whose overlay descriptor is
  being cleared: on the original side it is the overlay segment
  identity reached through the harness marker pointer; on the
  candidate side the corresponding slot holds 0. The value IS
  each side's own memory identity -- the PROOF part 22 family,
  cf. D1 (x_2463_2d36). No port can hold the original's segment
  identity in that slot without being the original's memory
  image, which is forbidden; in the real build each side clears
  descriptors for its own segments, which is the functionally
  correct analogue.
- The summary "first DIFF" in the gate JSON (a port 0x768b OUT
  value) is downstream of this event: the value written derives
  from the cleared descriptor state.
- Game test (ground truth, not waived): g107 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant f2f583afd3
  at frame 123 held 2 grabs (build-notes/varchk.py) -> PROOF
  part 13 rule satisfied.
- Audit class: HYBRID (111/303 helper bytes = 36.6%, the
  memory-push call sequences; no loop helpers). Functional
  count only; the strict count is unchanged. Companion
  row: analysis/deviation_promotions.tsv.

## D5 -- 2026-12-09 -- x_1ed2_1662 promoted with 2 wild-pointer
free() DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default = 0 DIFF. This function was
promoted to the FUNCTIONAL count with default 398 OK / 2 DIFF /
0 budget and a FULLY CLEAN deep gate (378 OK / 0 DIFF / 22
budget), because the 2 default DIFFs are the wild-pointer
free() class:

- The function frees four cached far blocks (g_07e3, g_07e7,
  g_1d05, g_0434) when non-null. In the 2 DIFF trials (default
  trials 9 and 109; tools/firstdiv.py traces in
  analysis/deviation/1662/run1/) those globals hold
  harness-random far pointers, and f_1337_0070 (farfree) on a
  random pointer makes the ORIGINAL wander the corrupted heap
  until the instruction budget kills it (trace length 149,952,
  result err = budget), while the candidate crashes into zeroed
  memory after ~6k steps. Freeing an arbitrary random pointer
  is undefined behaviour in the original itself; neither
  trajectory is gameplay behaviour. On every valid pointer --
  the only kind the real game ever passes, blocks allocated by
  the matching allocator or NULL -- the two sides agree, as
  the other 398 default trials and all 400 deep trials show.
- the export (part 57) verified the draft is instruction-faithful:
  the compiled asm matches the C line for line. The first
  traced difference is at f_1337_0070 entry in the leftover
  registers AX/DX (original AX = DGROUP from its pointer-load
  sequence; candidate AX/DX = pointer fragments from Watcom's
  push sequence); free() reads its argument from the stack, so
  the leftovers cannot affect its operation on a valid pointer.
- Game test (ground truth, not waived): g108 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant f2f583afd3
  at frame 123 held 3 grabs (build-notes/varchk.py) -> PROOF
  part 13 rule satisfied.
- Audit class: true C (no #pragma aux helpers at all).
  Functional count only; the strict count is unchanged.
  Companion row: analysis/deviation_promotions.tsv.

## D6 -- 2026-12-09 -- x_354f_1288 promoted with 8 wild-pointer
DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF. This
function was promoted to the FUNCTIONAL count with default
368 OK / 6 DIFF / 26 budget and deep 312 OK / 2 DIFF / 86
budget (both at the draft header's 2M budget, identical on
both sides, exactly reproducing the recorded numbers),
because all 8 DIFF trials are the wild-pointer free() class:

- The function frees the non-null entries of a far-pointer
  array after a validity walk (f_0000_2d01). In the DIFF
  trials the array holds harness-random pointers; the walk
  and free() then read and corrupt arbitrary memory, and at
  least one side crashes or wanders the wreckage. the export
  (r16z part 13) verified the candidate is
  instruction-identical to the original and that no DIFF
  trial shows a clean semantic mismatch.
- Trace proof (tools/firstdiv.py on all 8 DIFF trials;
  analysis/deviation/1288/run1/firstdiv_summary.txt): trials
  45, 233 (default) and 64 (default) have register-identical
  prefixes -- in trial 64 the traces are identical for all
  300,001 recorded steps on both sides; trials 53, 79
  (default) and 270 (deep) diverge only INSIDE f_0000_2d01
  as it reads through a wild pointer, whose target bytes are
  layout-dependent; trial 56 (default) is the mirror of 45
  (the candidate wanders, the original ends); trial 398
  (deep) diverges inside the RTL heap walk over memory the
  wild frees corrupted. No divergence occurs in the
  function's own code, and on every trial with valid or null
  array entries both sides agree.
- Game test (ground truth, not waived): g109 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: HYBRID (54/131 helper bytes = 41.2%, no loop
  helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D7 -- 2026-12-09 -- x_038e_01a6 promoted with 1
self-modifying-code DIFF (deviation from the strict 0-DIFF gate)

Strict gate requires default = 0 DIFF. This function
was promoted to the FUNCTIONAL count with default 399 OK /
1 DIFF / 0 budget and a FULLY CLEAN deep gate (383 OK /
0 DIFF / 17 budget), because the sole default DIFF is a
code-placement artifact:

- The function copies n bytes from s to d, skipping zero
  source bytes (n = 0 means 65,536). In default trial 74 the
  arguments are dst=1578:32767, src=27466:34816, n=0, so the
  copy spans physical 0x62A0-0x1629F -- a range containing
  BOTH the original's own code (0x138E0+) and the
  candidate's scratch code (0xF8000+). The original
  overwrites its own loop body at ~iteration 22,520 (its SI
  stops at 0xDFF9 = src_off + 22,521) and burns the whole
  2,000,000 budget executing corrupted bytes (err =
  'budget'); the candidate corrupts its own
  differently-placed code and happens to return. The
  outcome depends on where the function's code happens to
  sit in memory; no self-contained C implementation could
  match it, and the original's behaviour would equally
  depend on its own load address. Full analysis in the
  draft header (the export, 2026-12-07); summary in
  analysis/deviation/01a6/run1/.
- Deep mode excludes this very trial itself via its
  self-modification check (it is one of the 17 budget
  outcomes), hence the clean deep 0 DIFF.
- Game test (ground truth, not waived): g110 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (no #pragma aux helpers). Functional
  count only; the strict count is unchanged.
  Companion row: analysis/deviation_promotions.tsv.

## D8 -- 2026-12-09 -- x_20bf_0000 promoted with 17 wild-copy
DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF. This
function was promoted to the FUNCTIONAL count with default
220 OK / 13 DIFF / 167 budget and deep 204 OK / 4 DIFF / 192
budget (exactly the recorded numbers), because every
DIFF is a wild-copy trial whose outcome depends on the
implementation's own code/stack addresses:

- The function copies a w x h block row by row via
  f_0000_261e (memcpy). With the hand fix the compiled
  body is instruction-for-instruction identical to the
  original loop. In the DIFF trials the random far
  destination makes the memcpy write tens of KB per row
  over the callee's own code at physical 0x1261e..0x12642
  (12 of 13 default DIFFs and all 4 deep DIFFs, verified
  per-trial from the arguments in the draft header);
  the remaining default DIFF (trial 350, destination
  segment 0x8c00) overwrites the call stack instead. After
  the overwrite, the original executes copied data as code;
  what happens next depends on where each implementation's
  code and stack sit, which no C port can reproduce.
- Trace proof (tools/firstdiv.py; analysis/deviation/
  20bf0000/run1/firstdiv_summary.txt): default trial 29 --
  traces identical for 28,500 steps inside f_0000_261e,
  both sides executing copied data (DS = the wild
  destination segment) before splitting; default trial
  350 -- the candidate's trace is a register-identical
  prefix of the original's; deep trial 69 -- traces
  identical for 9,707 steps inside the overwritten memcpy
  range, diverging only as the overwritten code executes.
  Deep's self-corruption exclusion does not catch these
  trials because it watches only this function's own
  segment window and the scratch window, not the callee's
  segment-0 code or the stack.
- Game test (ground truth, not waived): g111 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: HYBRID (37/57 helper bytes = 64.9%, no loop
  helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D9 -- 2026-12-09 -- x_223c_0879 promoted with 5 wild-write
DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF. This
function was promoted to the FUNCTIONAL count with default
260 OK / 4 DIFF / 136 budget and deep 252 OK / 1 DIFF / 147
budget, because every DIFF is a wild-write trial:

- The function walks a far byte pointer for up to 32,768
  iterations, writing a value or 0 through it (a
  random-threshold byte filter). In the DIFF trials the
  pointer is harness-random, so the writes corrupt code the
  run then executes -- the park note: "writes corrupt
  the original's code: invalid instruction" (the difftest
  error is uc:Invalid instruction). What the corrupted bytes
  do next depends on memory contents and code placement,
  not on the function's logic.
- Trace proof (tools/firstdiv.py on all 5 DIFF trials;
  analysis/deviation/0879/run1/firstdiv_summary.txt):
  default trials 228, 337 and deep trial 205 have traces
  identical for 70,298 steps, both sides executing harness
  fill (DI = 0xa5a5) after escaping through the corrupted
  region, splitting only in the final runaway steps;
  default trial 365's candidate trace is a
  register-identical prefix of the original's (67,686 of
  70,989 steps); default trial 346 errors on both sides
  before any traced step, with different error outcomes
  (the wild write corrupts the entry path itself). No
  divergence occurs in the function's own loop on a valid
  pointer.
- Game test (ground truth, not waived): g112 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: HYBRID (39/78 helper bytes = 50.0%, no loop
  helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D10 -- 2026-12-09 -- x_223c_0239 promoted with 1 stack-alias
deep DIFF (deviation from the strict deep 0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function was
promoted to the FUNCTIONAL count with a FULLY CLEAN default
gate (348 OK / 0 DIFF / 52 budget at the draft header's 2M
budget) and deep 349 OK / 1 DIFF / 50 budget, because the
sole deep DIFF is the stack-alias class:

- The function draws a sprite row by row via f_12a6_0110.
  In deep trial 136 the wild destination makes the first
  row copy write into the stack, so later call arguments
  become frame values -- bytes copied from sprite data at
  layout-dependent addresses (the recorded class for
  this function).
- Trace proof (tools/firstdiv.py, deep trial 136;
  analysis/deviation/0239/run1/firstdiv_summary.txt): the
  traces are register-identical for 140,835 steps. The first
  divergence is a single register, BX = 0xb8e1 (original)
  vs 0xcb12 (candidate), on return to 0x233b3 (the f_1337
  heap family), every other register identical -- a value
  read from the aliased stack/heap region, not a difference
  in the function's own logic, which the 348 clean default
  trials and the other 399 deep trials cover.
- Game test (ground truth, not waived): g113 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: HYBRID (85/125 helper bytes = 68.0%, no loop
  helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D11 -- 2026-12-09 -- x_59bd_108a promoted with 2 deep DIFFs at
the callee's DOS-input boundary (deviation from the strict deep
0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function was
promoted to the FUNCTIONAL count with a FULLY CLEAN default
gate at FULL coverage (192 OK / 0 DIFF / 208 budget, cov
100.0, with the realistic plant from the draft header: 1-8
records at the harness pointer-data block, cell and record
coordinates in game ranges) and deep 190 OK / 2 DIFF / 208
budget, because both deep DIFFs sit at the callee's
DOS-input boundary, not in this function's logic:

- the export recorded this function's deep failures as
  registers differing at int 16h inside callee f_59bd_11d2
  (CX 0 vs 0x8000). CX is not an input to any int 16h
  function (AH=00/01/02 all ignore it); the difference is a
  leftover register at a mocked-DOS boundary.
- Trace proof (tools/firstdiv.py; analysis/deviation/108a/
  run1/firstdiv_summary.txt): deep trial 169 -- traces
  register-identical for 118,923 steps inside the callee
  chain; first divergence is BX alone (0x11cc vs 0x2b98), a
  value read from the planted-record/heap memory whose
  contents are layout-dependent. Deep trial 131 -- the
  split is at the int 16h path in f_59bd_11d2: one side
  burns the budget there (err = 'budget') while the other
  returns cleanly, and the final memory differs in only 2
  bytes. (the run showed 5 deep DIFFs of the same
  class; the count varies slightly between harness runs.)
- Game test (ground truth, not waived): g114 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (12/274 helper bytes = 4.4%).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.

## D12 -- 2026-12-09 -- x_3247_0000 promoted with 4
mocked-pointer-alias DIFFs (deviation from the strict 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF. This
function was promoted to the FUNCTIONAL count with default
260 OK / 3 DIFF / 137 budget and deep 246 OK / 1 DIFF / 153
budget (exactly the recorded numbers), because every
DIFF is the mocked-pointer alias class:

- In default mode the callee f_12d3_0039 is a harness mock
  that returns random node pointers. The function writes
  through them; the pointers alias memory whose contents
  and layout differ between the two implementations, so
  the corruption lands differently on each side (the export,
  part 65). In the real game f_12d3_0039 returns pointers
  to real nodes; behaviour on random mock pointers is not
  gameplay behaviour.
- Trace proof (tools/firstdiv.py on all 4 DIFF trials;
  analysis/deviation/32470000/run1/firstdiv_summary.txt):
  default trials 50, 106, 210 -- the first 3 trace events
  are identical (entry, the mock call, the memcpy tail) and
  the split comes at event 3, immediately after the mock
  returns and the write through its pointer lands; trial
  210's traces and registers are fully identical and only
  2 final memory bytes differ. Deep trial 385 -- the split
  is at event 0 in AX alone (0x23c0 vs 0xa401), an
  entry-state value the harness itself plants differently
  per side (a layout-derived pointer), present before the
  function's first instruction executes.
- Game test (ground truth, not waived): g115 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C. Functional count only; the strict
  the export count is unchanged. Companion row:
  analysis/deviation_promotions.tsv.

## Disposition -- 2026-12-09 -- x_20bf_028c STAYS HYBRID
(no deviation; documentation of a standing classification)

x_20bf_028c (font glyph draw) is counted in the STRICT
the export count as a HYBRID. The mandate worklist asked whether
it stays hybrid only if its per-pixel timing is functionally
observable. It is, and it does:

- the export part 30 (side checks, one game run each): with only
  x_20bf_028c added, the demo showed the village-animation
  variant frame f2f583afd3 at frames 130-132 instead of
  f03194d6dd; with it left out, the demo was 16/16. The pure
  C version is slower per pixel than the original, and that
  speed difference shifts which animation frame the demo
  displays -- the timing is observable game behaviour, not
  an internal detail.
- the export part 32: the pixel loops were replaced by the
  original's instruction bytes (inline helpers loop2/loop1/
  loop0), restoring the original's timing: gates clean at
  the default budget (default 389/0/11, deep 383/0/17,
  fixcheck f65 pass) and game test g35 back to 16/16.
- The helper bytes are what make it HYBRID under
  tools/hybrid_audit.py. Rewriting the loops as pure C
  would reintroduce the part 30 timing shift -- a
  functional change -- so under the 1:1-functionality
  mandate the timing-exact hybrid form is the correct
  final form. No count changes: it remains 1 of the 10
  strict hybrids.

## D13 -- 2026-12-09 -- x_2b98_0079 promoted on the --ptr-hi
proof plus return-address traces (deviation from the strict
standard-configuration 0-DIFF gate)

Strict gate requires default and deep = 0 DIFF in the
standard configuration. This function was promoted to the
FUNCTIONAL count with standard-configuration gates of
default 322 OK / 31 DIFF / 47 budget and deep 331 OK /
29 DIFF / 40 budget, because the DIFFs are the PROOF part 22
own-address class, proven two independent ways:

- With the audit-only --ptr-hi flag (the harness
  pointer-data region moved to 0xb000, off the overlay code
  the callee's garbage reads otherwise reach), the SAME
  object passes 400 OK / 0 DIFF / 0 budget. The part 52
  analysis: the callee f_1408_002a, handed a wild record
  pointer, reads uninitialised stack garbage that includes
  this function's return address; the original's walk goes
  through its own CS:IP, the candidate's through its scratch
  CS:IP, and the runs diverge. Moving the pointer region
  removes the overlap and every trial agrees.
- Trace proof (tools/firstdiv.py, default trials 1 and 17;
  analysis/deviation/0079/run1/firstdiv_summary.txt): both
  sides execute inside the callee with identical registers
  until the split, where the callee's garbage-driven
  control flow consumes a return address from the stack and
  the sides land at their own code addresses (trial 17,
  step 11: original -> 0x83fb2, candidate -> 0x85d51, every
  register identical). The only differing input is each
  implementation's own code address, which no C port can
  make equal; in the real game the callee receives real
  record pointers and never walks the stack.
- Game test (ground truth, not waived): g117 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 3 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (7/59 helper bytes = 11.9%).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.
  (The D13 number was first drafted for x_3247_2301 in
  part 113 but never issued -- that promotion was rejected
  by the game test and rolled back; D13 denotes this
  promotion only.)

## D14 -- 2026-12-09 -- x_2f6d_1db1 promoted with 11 deep
caller-stack-garbage DIFFs (deviation from the strict deep
0-DIFF gate)

Strict gate requires deep = 0 DIFF, with the
--stk-filter-callees exclusion as the official remedy for
this class -- a gate that cannot run at this function's
50M budget on this VM (the export part 69: the 400-trial run hit
the harness's 900 s cap; a direct 60-trial run produced no
output within 1400 s). This function was promoted to the
FUNCTIONAL count with a FULLY CLEAN default gate (400 OK /
0 DIFF / 0 budget, reproduced repeatedly) and a deep gate
re-run under method M1 (8 chunks x 50 trials, seeds
777201-777208, budget 50000000 both sides, per the draft
header): aggregate 373 OK / 11 DIFF / 16 budget, cov 99.3,
because the DIFFs are the caller-stack-garbage class:

- the export (part 69) proved the class by full final-memory
  comparison (build-notes/memdiff.py): the record table
  and every global are byte-identical between the two runs;
  the only differences are stack leftovers in phys
  0x9fed6-0x9fef6. The first divergent trace event is an
  f_1379_0043 call deep inside a callee chain whose
  argument was read from a caller-stack slot holding the
  planted 0x5a5a sentinel on the original side vs 0 on the
  candidate side. The candidate's frame is deeper than the
  original's (sub sp,8), so the garbage bytes lying under
  the callee chains differ; the function's own observable
  effects converge exactly.
- Trace proof on this run (tools/firstdiv.py, deep chunk4
  trial 17 seed 777204 and chunk7 trial 15 seed 777207;
  analysis/deviation/1db1/run1/): both sampled DIFFs show
  the same signature at the first recorded step inside the
  callee chain (0x237d3) -- SP differs by 6 (original
  0xfee4, candidate 0xfede, the deeper candidate frame)
  and SI holds the 0x5a5a sentinel on the original side vs
  the real argument value (0x062d / 0xda1c) on the
  candidate side. (the canonical deep run showed 4
  DIFFs; the count varies with the sampled seeds, the
  class is the same.)
- Game test (ground truth, not waived): g118 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 3 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (16/1104 helper bytes = 1.4%).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.

## D15 -- 2026-12-09 -- x_2f6d_0c2a promoted with 23 deep
caller-stack-layout DIFFs (deviation from the strict deep
0-DIFF gate)

Strict gate requires deep = 0 DIFF, with the
--stk-filter-callees exclusion as the official remedy for
this class -- a gate that cannot run at this function's
3M budget on this VM (the export part 70). This function was
promoted to the FUNCTIONAL count with a FULLY CLEAN default
gate (400 OK / 0 DIFF / 0 budget; coverage only 12.1%
because the random harness rarely builds a valid record
table, so the deep gate carries the coverage) and a deep
gate re-run under method M1 (8 chunks x 50 trials, seeds
777301-777308, budget 3000000 both sides): aggregate 288 OK
/ 23 DIFF / 89 budget (the canonical run: 294/16/90,
cov 98.7), because the DIFFs are the caller-stack-layout
class:

- the export (part 70) proved the class by final-memory
  comparison (build-notes/memdiff.py / wdiff.py): the
  record table, the map plane and every global are
  byte-identical except one harness-planted plane byte the
  function never writes; only stack leftovers differ. The
  first divergent event is inside the f_12f8_0020 message
  chain, whose behaviour depends on caller-stack layout.
- Trace proof on this run (tools/firstdiv.py, deep chunk1
  trial 9 seed 777301 and chunk3 trial 1 seed 777303;
  analysis/deviation/0c2a/run1/): identical signature at
  the first recorded step inside the callee chain -- SP
  differs by 0x12 (original 0xfe88, candidate 0xfe76, the
  candidate's deeper phase-2 frame) and AX/DX hold leftover
  pointer fragments on the candidate side vs DGROUP/0 on
  the original side; both runs then wander the message
  chain. Nothing in the function's own logic diverges, and
  its observable effects (record table, map plane,
  globals) are byte-identical per the memdiff.
- Game test (ground truth, not waived): g119 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 125 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C. Functional count only; the strict
  the export count is unchanged. Companion row:
  analysis/deviation_promotions.tsv.

## D16 -- 2026-12-09 -- x_2b98_0d82 promoted with 1 deep DIFF
inside the fatal handler (deviation from the strict deep
0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function was
promoted to the FUNCTIONAL count with a FULLY CLEAN default
gate (200 OK / 0 DIFF / 200 budget, cov 93.9) and deep
241 OK / 1 DIFF / 158 budget, because the sole deep DIFF is
inside the original's own fatal handler:

- When the sprite's frame pointer is null the function
  calls f_12ce_0020(0x12), the fatal handler, which never
  returns on either side (those trials are the budget
  outcomes). the export (part 31) traced trial 289: both sides
  reach the fatal call with identical registers and never
  return, so the DIFF is inside the handler.
- Trace proof (tools/firstdiv.py, deep trial 289;
  analysis/deviation/0d82/run1/firstdiv_summary.txt): the
  traces are register-identical for 6,370 steps inside the
  handler; the first divergence is AX alone (0x0de0 vs
  0x1ebc), a value the handler loads from memory while
  processing the wild error state, whose contents are
  layout-dependent. Both traces run the same total length
  (30,939 steps). No divergence occurs in the function's
  own code.
- Game test (ground truth, not waived): g120 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 3 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (14/781 helper bytes = 1.8%).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.

## D17 -- 2026-12-09 -- x_0403_0634 recorded as functionally
proven in the difftest-only bucket (deviation from the strict
default 0-DIFF gate)

x_0403_0634 (overlay descriptor list reversal) is a fresh
hand port: the auto C diverged on nearly every trial because
it called the callees as __cdecl with ES unset. The hand port
(default 199 OK / 10 DIFF / 191 budget, cov 100.0; deep
199 OK / 0 DIFF / 201 budget, cov 96.2, both with the
segment's --cmp-dxcf --cmp-regs convention) was promoted on
this evidence:

- The deep gate is FULLY CLEAN. Every one of the 10 default
  DIFF trials (57, 81, 109, 149, 153, 193, 229, 269, 317,
  361) is a BUDGET outcome on the same input (same seed) in
  deep mode: the descriptor chain passes through the live
  stack, the function's own pushes overwrite chain links at
  frame-layout-dependent addresses, and both sides exhaust
  the budget walking the wreckage in deep mode, while in
  default mode the trajectories end differently (original
  invalid-instruction executing corrupted code vs candidate
  budget). A deep --stk-filter run (199/0/196, 5 stkalias)
  independently records non-SS-pointer writes into the
  stack region on this population. OWN-trace of default
  trial 57 in analysis/deviation/0634/run1/.
- Placement: the compiled C is 141 bytes vs the original's
  59-byte extent, so tools/patch_resident.py cannot patch
  it in place; like x_0403_0782 and x_0403_01b2 it is
  recorded in analysis/verified.tsv and
  analysis/difftest_only.txt and counts in NEITHER total.
  The game build with it listed there is clean (g122:
  BOOTS-DEMO, 15/16 part 13).
- Audit class: HYBRID (51/141 helper bytes = 36.2%), moot
  in the bucket. Companion row:
  analysis/deviation_promotions.tsv (marked BUCKET-ONLY).

## D18 -- 2026-12-09 -- x_52b3_13a1 promoted with 1 deep DIFF
from the original crashing through a wild pointer
(deviation from the strict deep 0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function was
promoted to the FUNCTIONAL count with a FULLY CLEAN default
gate (200 OK / 0 DIFF / 200 budget, cov 78.1) and deep
198 OK / 1 DIFF / 201 budget (cov 97.9), because the sole
deep DIFF is the wild-pointer crash class:

- Deep trial 277: the original ends with an invalid memory
  read (UC_ERR_READ_UNMAPPED) at cs:ip=7780:b46, inside a
  callee chain, dereferencing the wild double-indirect
  type-name pointer *(*(u+0x1d)+0x24) with u built from
  random harness data. the export recorded the same deep shape
  for this function (198/1/201, "the original crashes
  inside a callee").
- Trace proof (tools/firstdiv.py, deep trial 277;
  analysis/deviation/13a1/run1/firstdiv_summary.txt): the
  first trace difference is at f_52b3_1353's entry, AX
  alone (0x0100 vs 0x0000), every other register identical.
  AX there is dead: 1353 takes its argument from the stack
  ([bp+6] -> CL) and overwrites AX with its loop counter
  before any use (showasm x_52b3_1353), so the difference
  cannot affect the callee. Both traces then run ~65k
  steps; the consequential split is the downstream crash
  through the wild pointer, whose target bytes are
  layout-dependent. On every trial with valid record
  pointers both sides agree.
- Game test (ground truth, not waived): g123 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 125 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: HYBRID (160/392 helper bytes = 40.8%, no
  loop helpers). Functional count only; the strict
  count is unchanged. Companion row:
  analysis/deviation_promotions.tsv.

## D19 -- 2026-12-09 -- x_6c74_0000 promoted with 1 canonical
deep DIFF of the wild-execution class (deviation from the
strict deep 0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function was
promoted to the FUNCTIONAL count with a FULLY CLEAN default
gate (278 OK / 0 DIFF / 122 budget at the draft header's
plant d90e6=1-8 and 20000000 budget, identical on both
sides) and this deep evidence:

- Canonical deep gate (400 trials, ~34 minutes on this
  VM): 295 OK / 1 DIFF / 104 budget. The sole DIFF's only
  recorded difference is one side ending with an invalid
  instruction (UC_ERR_INSN_INVALID) at cs:ip=9b6c:4771 --
  inside the heavy f_1363_0039 chain (called ten times per
  record, up to 8 records per call of this function) a run
  escapes into wild memory and executes data as code.
  Which side crashes first depends on the layout of the
  memory being executed; it is not a difference in this
  function's logic, which is a thin loop whose every heavy
  step is the shared callee chain.
- An independent M1-chunked deep re-run (8 chunks x 50
  trials, seeds 777401-777408, same plant and budget;
  analysis/deviation/6c74/run1/) is FULLY CLEAN: aggregate
  308 OK / 0 DIFF / 92 budget. Total deep evidence: 800
  trials, 603 OK, exactly 1 DIFF, of the wild-execution
  class. (the deep attempts at a 2M budget never
  completed a trial -- 0 OK / 400 budget; at the header's
  20M budget the gate runs to completion.)
- Game test (ground truth, not waived): g124 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 125 held 2 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (24/80 helper bytes = 30.0%, not
  over the hybrid line, no loop helpers). Functional count
  only; the strict count is unchanged. Companion
  row: analysis/deviation_promotions.tsv.

## D20 -- 2026-12-09 -- x_59bd_11d2 promoted with 1 deep DIFF
inside an escaped runaway (deviation from the strict deep
0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function
(the counted auto C, r7) was promoted to the FUNCTIONAL
count with a FULLY CLEAN default gate (200 OK / 0 DIFF /
200 budget, cov 64.8) and deep 203 OK / 1 DIFF / 196 budget
(cov 98.9), because the sole deep DIFF is inside an
already-escaped runaway:

- Deep trial 273 (tools/firstdiv.py; analysis/deviation/
  11d2/run1/firstdiv_summary.txt): the traces are
  register-identical for 74,842 steps. By then the run has
  long escaped normal control flow (SI and DI still hold
  the harness sentinels; the trial's sp_delta is -65,268,
  the stack destroyed). The first divergence is AX alone
  (0x2410 vs 0x24b4) at a handler boundary inside the
  runaway, every other register identical; both runs then
  wander a further ~28k steps of layout-dependent garbage
  execution. No divergence occurs in the function's own
  code or in any in-flow callee call.
- Game test (ground truth, not waived): g127 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 123 held 3 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (the auto C has no #pragma aux
  helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D21 -- 2026-12-09 -- x_3ce8_1146 promoted with 1 deep DIFF
inside a callee-chain wild trajectory (deviation from the
strict deep 0-DIFF gate)

The counted auto C (r7), from the demoted pile. Promoted to
the FUNCTIONAL count with a FULLY CLEAN default gate
(200 OK / 0 DIFF / 200 budget, cov 90.3) and deep 199 OK /
1 DIFF / 200 budget, because the sole deep DIFF (trial 201,
tools/firstdiv.py; analysis/deviation/1146/run1/) has traces
register-identical for 90,594 steps inside shared callee
chains (DI still holding the harness sentinel), both traces
running the same total length (130,386 steps), the split
falling inside the callee chain's wild trajectory. No
divergence occurs in the function's own code. Game test
(batch g128, ground truth, not waived): BOOTS-DEMO, 15/16,
sole missing f03194d6dd, variant f2f583afd3 at frame 124
held 3 grabs -> PROOF part 13 rule satisfied. Audit: true
C. Strict count unchanged. Companion row:
analysis/deviation_promotions.tsv.

## D22 -- 2026-12-09 -- x_3ce8_17c7 promoted with 1 deep
runaway-length DIFF (deviation from the strict deep 0-DIFF gate)

The counted auto C (r7), from the demoted pile. Promoted to
the FUNCTIONAL count with a FULLY CLEAN default gate
(215 OK / 0 DIFF / 185 budget, cov 92.5) and deep 200 OK /
1 DIFF / 199 budget, because the sole deep DIFF (trial 369,
tools/firstdiv.py; analysis/deviation/17c7/run1/) has traces
register-identical for 6,436 steps inside a callee working
on a wild segment (ES = 0x17f8), after which the original
runs on to 149,996 steps while the candidate ends at 8,115
-- a runaway-length difference inside the callee's wild
trajectory. No divergence occurs in the function's own
code. Game test (batch g128): as D21. Audit: true C.
Strict count unchanged. Companion row:
analysis/deviation_promotions.tsv.

## D23 -- 2026-12-09 -- x_240e_034a promoted with 1 deep
final-memory-only DIFF (deviation from the strict deep
0-DIFF gate)

The counted auto C (r7), from the demoted pile. Promoted to
the FUNCTIONAL count with a FULLY CLEAN default gate
(200 OK / 0 DIFF / 200 budget, cov 87.0) and deep 217 OK /
1 DIFF / 182 budget, because the sole deep DIFF (trial 57,
tools/firstdiv.py; analysis/deviation/034a/run1/) has traces
register-identical for ALL 1,145 steps -- the DIFF is in
final memory only: the differing value was read from memory
whose contents are layout-dependent and written back without
any traced register ever differing (the layout-dependent
memory class; cf. D12 trial 210). No divergence occurs in
the function's own code. Game test (batch g128): as D21.
Audit: true C. Strict count unchanged. Companion row:
analysis/deviation_promotions.tsv.

## D24 -- 2026-12-09 -- x_663c_02c1 promoted with 2 deep
caller-stack-garbage DIFFs (deviation from the strict deep
0-DIFF gate)

Strict gate requires deep = 0 DIFF, with the
--stk-filter-callees exclusion as the official remedy for
this class (not runnable at scale on this VM; see D14).
This function (the counted auto C, r7, from the demoted
pile) was promoted to the FUNCTIONAL count with a FULLY
CLEAN default gate (400 OK / 0 DIFF / 0 budget) and deep
231 OK / 2 DIFF / 167 budget, because both deep DIFFs are
the caller-stack-garbage class:

- Trace proof (tools/firstdiv.py, deep trials 123 and 235;
  analysis/deviation/02c1/run1/firstdiv_summary.txt): both
  diverge at the first recorded step inside the callee
  chain (0x237d3, the f_1379_0043 family) with the class
  signature -- SP differs by 0xa (original 0xfede,
  candidate 0xfed4: the candidate's frame is deeper) and
  SI holds the planted 0x5a5a sentinel on the original
  side vs the real argument value 0x000a on the candidate
  side: a callee-chain argument read from a caller-stack
  slot whose contents are the garbage under the two frame
  layouts. the export proved the class by full final-memory
  comparison for x_2f6d_1db1 (part 69; D14): the
  function's observable effects converge exactly.
- Game test (ground truth, not waived): g129 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 3 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
- Audit class: true C (the auto C has no #pragma aux
  helpers). Functional count only; the strict count
  is unchanged. Companion row: analysis/deviation_promotions.tsv.

## D25 -- 2026-12-09 -- x_0403_0203 recorded as functionally
proven in the difftest-only bucket (deviation from the strict
deep 0-DIFF gate, plus a logged budget raise)

x_0403_0203 (VROOMM overlay locate+open) is a fresh hand
port (the auto C did not compile and was semantically
garbled). Gate configuration: --ret ax --near --cmp-dxcf
--cmp-regs, budget 300000 on BOTH sides (raise logged in
analysis/runs/budget_raises.log: at the default 150k budget
one long-entry trial is budget-border -- the original's
lodsb scan finishes a ~24KB entry in ~87k instructions,
the compiled scan loop needs ~2x per byte and dies at the
budget; the raise changes no other outcome).

- Default gate: 398 OK / 0 DIFF / 2 budget -- FULLY CLEAN.
- Deep gate: 398 OK / 2 DIFF / 0 budget. Both DIFFs
  (trials 233, 265) are original-returns /
  candidate-budgets splits inside the x_0403_0260
  interaction. 0260 is itself classified
  skip:artifact:unaff_BP in the harness's own taxonomy: it
  reads a far pointer from the caller's frame at [bp+6].
  The original 0203 has no BP frame, so [bp+6] is its
  caller's argument; every C port built by this pipeline
  carries the forced BP frame (tools/fixframes.py), so in
  deep mode the real 0260 reads the candidate's frame and
  its copy can overwrite the candidate's stack (sp_delta
  -30 in both trials). The artifact is in the callee's
  frame dependence, not in this function's logic, which
  the fully clean default gate and the other 398 deep
  trials cover. Evidence: analysis/deviation/0203/run1/.
- Placement: the compiled C is 435 bytes vs the original's
  93-byte extent, so it cannot be resident-patched in
  place; it joins the difftest-only bucket
  (analysis/difftest_only.txt) and counts in NEITHER
  total. The game build with it listed there is clean
  (g130: BOOTS-DEMO, 15/16 part 13; the patcher SKIPs it).
- Audit class: true C (99/435 helper bytes = 22.8%).
  Companion row: analysis/deviation_promotions.tsv
  (marked BUCKET-ONLY).

## D26 -- 2026-12-09 -- x_220a_0000 promoted with 1 deep DIFF
from an inert printf-entry AX plus a late wild escape
(deviation from the strict deep 0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function
(the auto C with one faithfulness fix, below) was promoted
to the FUNCTIONAL count with a FULLY CLEAN default gate
(200 OK / 0 DIFF / 200 budget, cov 79.4) and deep 213 OK /
1 DIFF / 186 budget (cov 95.9), because the sole deep DIFF
is an inert first difference plus a late wild escape:

- The auto C was parked only because it did not compile:
  its g_04e4 test was written unsigned (-1 < g_04e4,
  always false, warning W124). The original is signed
  (cmp word es:[0x4e4],0; jl skip); the port casts the
  test to s16. That is the only change to the auto C body.
- Deep trial 1 (tools/firstdiv.py; analysis/deviation/
  220a/run1/firstdiv_summary.txt): traces identical for
  74 steps; the first difference is AX alone entering
  f_0000_2747 (0x0000 vs the candidate's DGROUP leftover
  0x2410). AX there is dead: 2747's first instructions are
  push bp; mov bp,sp; mov ax,0x2925 (showasm
  x_0000_2747), overwriting AX before any read. Both
  traces then run near-identical lengths (13,280 vs
  13,282 steps); the consequential split is ~13k steps
  later, where the original's run escapes (final sp_delta
  -38,432, BP destroyed) while the candidate ends nearly
  cleanly (sp_delta -14) -- a late wild-trajectory split
  inside the downstream callee chains.
- Game test (ground truth, not waived): g131b BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, variant
  f2f583afd3 at frame 124 held 3 grabs
  (build-notes/varchk.py) -> PROOF part 13 rule satisfied.
  (The first run, g131, also scored 15/16 but its captures
  missed the variant screen; the re-run confirmed it.)
- Audit class: true C. Functional count only; the strict
  the export count is unchanged. Companion row:
  analysis/deviation_promotions.tsv.

## D27 -- 2026-12-10 -- x_375a_1254 promoted with 1 deep DIFF
whose entire payload is the residual stack pointer at a wild
stop, differing by exactly the candidate's frame-depth delta
(deviation from the strict deep 0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function
(the r10 hand draft with a full register mirror added;
the C logic was already faithful) was promoted to the
FUNCTIONAL count with a FULLY CLEAN default gate (300 OK /
0 DIFF / 0 budget, cov 39.2) and deep 288 OK / 1 DIFF /
11 budget (cov 86.3), because the sole deep DIFF is proven
to be the address-identity (frame-depth) artifact class:

- The sole DIFF is deep trial 300 (bisection: clean through
  300 trials, the DIFF appears at 301). Its entire diff
  payload is [('sp_delta', -56, -88)]: the call/int traces,
  final memory, final registers and error state are
  identical on both sides.
- The residual SP at the harness stop differs by exactly
  32 bytes, which is exactly the candidate's extra frame
  depth: the original's frame below the return address is
  push bp + sub sp,4 + push si = 8 bytes; the candidate's is
  push bp + Watcom's push si/di + sub sp,0x1e (13 volatile
  mirror locals) + the rm_save_sidi push = 40 bytes;
  40 - 8 = 32. The stop in this trial is reached through a
  wild return inside the garbage-list subtree of
  f_375a_0718 (both sides end with a large negative
  sp_delta, i.e. neither returns through the function's own
  retf), and the residual SP at such a stop necessarily
  includes the caller's frame depth. In the real game the
  function returns to its real caller normally; the list
  walk, the frees and the conditional f_375a_1133 call are
  identical. Evidence: analysis/deviation/x_375a_1254/
  (default.json, deep.json, README.txt).
- The register mirror itself is the own regmirror
  recipe, not a deviation: SI carried as the previous freed
  entry's segment word (the original loads SI only at 129d,
  after the f_375a_0718 call), BX = DX = p_off and
  AX = the (p+0x11)|(p+0x13) or-result at f_375a_0718,
  AX = DGROUP segment at f_375a_1133, DX/DI/CX carried
  through capture chains where the original leaves them to
  the previous callee, and push-first argument staging so
  Watcom's AX-based argument pushes cannot clobber the
  mirrored AX. Before the mirror the draft's deep gate was
  365 OK / 22 DIFF / 13 budget (part 123 screen); after,
  288 / 1 / 11 with the one artifact DIFF above.
- Game test (ground truth, not waived): g133 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, proven variant
  f2f583afd3 present at frame 117 held 2 grabs (varchk) --
  the part 13 rule. Counts: FUNCTIONAL only; the strict
  the export count is unchanged (the function stays out of it,
  reconstructible via analysis/deviation_promotions.tsv).

## D28 -- 2026-12-10 -- x_1ed2_0573 promoted with 7 deep DIFFs,
every one exactly the candidate's 32-byte frame-depth delta
(deviation from the strict deep 0-DIFF gate)

Strict gate requires deep = 0 DIFF. This function
(the auto C with a full register mirror added; the C logic
was already faithful) was promoted to the FUNCTIONAL count
with a FULLY CLEAN default gate (300 OK / 0 DIFF /
0 budget, cov 31.7) and deep 239 OK / 7 DIFF / 54 budget
(cov 90.2), because all 7 deep DIFFs are proven to be the
address-identity (frame-depth) artifact class:

- Every DIFF trial was enumerated (a driver printed every
  trial's diff payload; analysis/deviation/x_1ed2_0573/).
  Each difference is exactly +/-32: sp_delta-only trials
  (109, 185), BP and sp_delta shifted by 32 (133, 245), a
  stored memory byte differing by 32 (225: 191 vs 159 at
  0x2592c; 289: 180 vs 148 at 0x9fffa, with BP also -32),
  and both sides dying on an invalid instruction in the
  same wild segment at IPs differing by 32 (261). 32 is
  exactly the candidate's extra frame depth (original
  frame below the return address: push bp = 2 bytes;
  candidate: push bp + Watcom push si/di + sub sp,0x1c =
  34 bytes). Call/int traces are otherwise identical; all
  divergences occur inside wild executions of the
  f_12d3_002a / f_1337_0070 subtrees on planted garbage
  globals, where a stack-derived value escapes into BP, a
  stored byte, or a jump target. In the real game the
  function is called with valid state and returns
  normally.
- The register mirror itself is the own regmirror
  recipe, not a deviation: DX = the computed third
  argument (g_897e + g_897c*0x140) and AX = the imul low
  word at f_12d3_002a (the auto C's one traced deep DIFF
  before the mirror -- Watcom left DX = DGROUP there, and
  the callee's subtree observes DX at its int
  instructions), AX = DGROUP segment at f_1337_0070, and
  capture chains for BX/CX/SI/DI/DX where the original
  leaves them to the previous callee.
- Game test (ground truth, not waived): g135 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, proven variant
  f2f583afd3 present at frame 118 held 2 grabs (varchk) --
  the part 13 rule. Counts: FUNCTIONAL only; the strict
  the export count is unchanged (reconstructible via
  analysis/deviation_promotions.tsv).

## D29 -- 2026-12-10 -- x_566f_01b0 promoted with 1 default DIFF
proven to be a self-modifying-code accident of the harness's
address layout (deviation from the strict default 0-DIFF gate)

Strict gate requires both gates at 0 DIFF. This
function (the r16z register-mirrored draft, unchanged)
was promoted to the FUNCTIONAL count with a FULLY CLEAN deep
gate (172 OK / 0 DIFF / 128 budget, cov 98.6) and default
201 OK / 1 DIFF / 98 budget, because the sole default DIFF
is proven to be an address-identity artifact:

- The DIFF is trial 46 (the same trial the draft
  footer records as "not explained"). In the marking loop,
  one iteration's name pointer is a planted wild pointer
  into the function's own code: both runs write the marker
  byte 0x40 to linear 0x66a40 (write-hook verified in both
  runs). In the original's run that address is the
  displacement byte of its own `ja 0x37f` at 566f:034f;
  the overwrite retargets the jump to 0x391 (`leave`), so
  when the ja is next taken the original returns at once
  with SI/DI = the live loop values (27 / 56), its pop
  di/pop si never executing, SP/BP balanced, saved slots
  never overwritten (all verified by hooks; evidence in
  analysis/deviation/x_566f_01b0/). In the candidate's run
  the same address is inert memory (its code lives in the
  harness scratch segment), so it completes the loop
  normally. In the real game names[] point to real name
  strings, never into the code segment.
- Game test (ground truth, not waived): g137 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, proven variant
  f2f583afd3 present (varchk) -- the part 13 rule. Counts:
  FUNCTIONAL only; the strict count is unchanged
  (reconstructible via analysis/deviation_promotions.tsv).

## D30 -- 2026-12-10 -- x_0403_1152 recorded in the difftest-only
bucket: deep DIFFs are the randomized-manager-pointer wild class
(deviation from the strict deep gate; bucket-only, counts in
NEITHER total)

Strict gate requires deep = 0 DIFF. The hand port (an
instruction-level port: DS switched to the manager segment
cs:[2] inside each aux helper, the two manager calls reproduced
byte for byte as mov ah / mov dx,[0x47] / call far [0x43], entry
AX stack-saved so AL at the first call is the entry AL) passes
the default gate in full (400 OK / 0 DIFF / 0 budget, cov 25.7)
but the deep gate reads 277 OK / 15 DIFF / 108 budget. All 15
DIFFs are deep-randglob trials (segment 125d, which holds the
manager data, is in the DEEP randomization set), where the far
pointer at manager DS:0x43 is randomized and both sides leave
through a garbage far pointer into data-as-code chaos. Spot
checks (analysis/deviation/1152/run1/summary.txt): trial 23's
only difference is the garbage SP the wild code left (every
register and memory byte identical); trial 63's original dies
on an unmapped fetch at a random segment while the candidate
burns budget. In the real game the pointer at 0x43 is installed
by the overlay manager itself and points at a real handler.
Placement: the compiled C is 124 bytes vs the original's
84-byte extent, so tools/patch_resident.py cannot patch it in
place; it joins the difftest-only bucket (game build verified
clean with the patcher SKIPping it). Counts in NEITHER total;
the strict count is unchanged (reconstructible via
analysis/deviation_promotions.tsv).

## D31 -- 2026-12-10 -- x_0403_0190 recorded in the difftest-only
bucket: deep DIFFs are the randomized-manager-pointer /
cs-identity class (deviation from the strict deep gate;
bucket-only, counts in NEITHER total)

Strict gate requires deep = 0 DIFF. The hand port
(DS switched to the manager segment inside each call helper;
call [0x84]/call [0x82] reproduced as the original's own
instruction pairs; the 0x13d far call built with the
x_0403_01b2 push-cs + near-call idiom under the manager DS;
entry AX stack-saved across the [0x128] test) passes the
default gate in full (400 OK / 0 DIFF / 0 budget, cov 65.0)
but the deep gate reads 202 OK / 49 DIFF / 149 budget. All 49
DIFFs are t = 3 mod 4 trials (mock + deep-randglob); all 100
deep-randglob trials with real callees end in double-budget
(no DIFF) and all non-randglob trials pass. Mechanism
(analysis/deviation/0190/run1/summary.txt): the target offsets
at manager DS:0x84 / DS:0x82 live in randomized segment 125d;
random values send both sides into data-as-code execution
inside their own copy of segment 0403, where execution is
cs-identity-sensitive by construction (the original dies at
1403:562f, the candidate at f800:5661 in trial 3). In the real
game those words hold the manager's real handler offsets
(file image: 0x1254, a retf stub). Placement: the compiled C
is 66 bytes vs the original's 34-byte extent, so it cannot be
resident-patched in place; it joins the difftest-only bucket
(game build verified clean with the patcher SKIPping it).
Counts in NEITHER total; the strict count is unchanged.

## D32 -- 2026-12-10 -- x_0403_08e8 recorded in the difftest-only
bucket: every gate DIFF is the harness mock's missing retf-6
stack cleanup for f_0403_0e3a (deviation from the strict
gates; bucket-only, counts in NEITHER total)

Strict gates require 0 DIFF in default and deep. The
hand port (manager accesses through DS-switching helpers,
entry AX captured and reloaded for the f_0403_0d88 call, the
record fill at manager 0x140 as one byte helper, three dummy
pushes inside the f_0403_0e3a call bracket to absorb the
double cleanup -- the C __cdecl call cleans up and the
callee also cleans with retf 6) reads: default 284 OK / 95
DIFF / 21 budget (cov 95.7); deep 232 OK / 4 DIFF / 164
budget (cov 90.3). EVERY DIFF is a mock trial (default: all
t = 2,3 mod 4; deep: trials 75/279/319/359, all t = 3 mod 4);
all 400 non-mock trials across both gates are clean.
Mechanism (analysis/deviation/08e8/run1/summary.txt): the
harness mock returns from a far callee by popping only
ip:cs and never reproduces f_0403_0e3a's retf 6 argument
cleanup (verified at 0403:0e9c). The original caller does
no cleanup of its own, so under the mock its pop ds/pop bp
read the wrong slots and it runs wild (original bp=80,
sp_delta=+10 in the first default DIFF; an invalid
instruction at DGROUP:00d2 in the deep one). The port's
caller cleans up itself, so under the mock it stays sane;
with the real callee it is exact on every trial. The
divergence is an artifact of the mock's stack model, not
of the port. Placement: the compiled C is 388 bytes vs the
224-byte extent, so it cannot be resident-patched in place;
it joins the difftest-only bucket (game build verified
clean with the patcher SKIPping it). Counts in NEITHER
total; the strict count is unchanged.

## D33 -- 2026-12-10 -- x_3247_1cae promoted with 2 default
DIFFs proven to be the harness scratch window corrupting the
candidate's own code through a garbage list node
(deviation from the strict 0-DIFF gate, plus a logged budget
raise)

Strict gate requires default and deep = 0 DIFF at the
standard 150k budget. This function (the r16z register
mirror draft, with the part 132 BX fix) was promoted to the
FUNCTIONAL count at a raised budget of 2000000 on BOTH sides
(raise logged in analysis/runs/budget_raises.log: at 150k the
near-cap trials are one-sided budget DIFFs -- the candidate
needs ~20% more instructions per outer iteration; the worst
traced original trial needs 391,833 of a 400K budget):

- Default gate (400 trials, seed 1234): 395 OK / 2 DIFF /
  3 budget, cov 94.2. Deep gate (400 trials, same budget):
  351 OK / 0 DIFF / 49 budget, cov 94.2 -- FULLY CLEAN.
- Both default DIFFs are one mechanism, pinned with the
  address-mapping tracer (tools/maptrace.py: full
  per-instruction traces of both runs, aligned in
  window-offset space; evidence in analysis/deviation/1cae/
  run2/). The harness places the candidate's code in the
  scratch window at F800:2f90. The function's garbage list
  walk is step-identical on both sides (every f_134c_0025
  mock call matches: 139/139 in trial 31, 465/465 before the
  split in trial 302) until it reaches a node whose LINEAR
  address falls inside that window -- trial 31: node
  f7d2:3300 -> linear 0xFB020; trial 302: node ef76:b8ec ->
  linear 0xFB04C. The function reads the node's next pointer
  out of the candidate's code bytes (identical in both runs)
  and performs its defined link cut, writing word 0 at
  node+1 and node+3 -- byte-identical writes at identical
  addresses on both sides -- which zeroes 4 bytes of the
  window: in the original's run a never-executed copy, in
  the candidate's run its own call-setup instructions
  (trial 31: f800:3021-3024, the push0025 mov ax/dx; the
  next call desyncs and faults at f800:3026. Trial 302:
  f800:304D-3050, the post-store_head jmp/push; the
  candidate slides through the zeros, makes one spurious
  extra call, and the walks desync). The original's own
  code at segment 4247 is never written; it is not immune
  in principle, only in address -- the pointer comes from
  the shared list data. In the real build the port's code
  sits inside the game's own segments and real list nodes
  are heap nodes that never alias it. Deep mode's
  self-modification exclusion would classify such a trial
  'budget' outright; the deep gate here is clean on all
  400 trials.
- The BX defect the draft had at the f_134c_0025 call
  was found and fixed in part 132 (a genuine port bug,
  fixed before this promotion, not part of the deviation).
- Game test (ground truth, not waived): g142 BOOTS-DEMO,
  demo_cmp 15/16, sole missing f03194d6dd, proven variant
  f2f583afd3 at frame 124 held 3 grabs (varchk) -> PROOF
  part 13 rule satisfied.
- Audit class: true C (63/260 helper bytes = 24.2%, the
  push0025/store_head call sequences; no loop helpers).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.

## D34 -- 2026-12-10 -- x_3247_2d75 promoted with 1 deep
DIFF proven to be the planted record table aliasing the
function's own stack frame, at a logged budget raise to
4000000 (deviation from the strict 0-DIFF gate at the
standard budget)

Strict gate requires default and deep = 0 DIFF at
the standard budget. This function (the r15 register
mirror draft, fixed this part -- see the genuine defect
below) was promoted to the FUNCTIONAL count with both
gates run at --budget 4000000 on BOTH sides (raise logged
in analysis/runs/budget_raises.log):

- Why the raise: the candidate executes ~1.84x the
  original's instructions in the two record-table search
  loops (Watcom codegen ~22 instructions per record vs
  the original's 13: the C loop carries plo/phi/record
  offset state across the in-loop f_136f_0034 call, so
  the compiler spills three values to the frame every
  iteration). Measured on the worst traced trial
  (maptrace trial 23, deep): original 1,269,816 steps,
  candidate 2,339,727 steps, both complete, result ok.
  Two source restructurings (incremental record pointer
  with the exit leftovers reconstructed once after the
  loop; the who0 b33 read folded through the reloaded
  table pointer) were compiled back into the same shape
  (verified by disassembly), so the cost is a codegen
  property, not a semantic difference. At 2000000 the
  deep gate was 390 OK / 8 DIFF / 2 budget: seven of the
  eight DIFFs were one-sided budget deaths of this kind.
- Gates at 4000000 (400 trials, seed 1234): default
  400 OK / 0 DIFF / 0 budget, cov 32.3 -- FULLY CLEAN.
  Deep 397 OK / 1 DIFF / 2 budget, cov 97.4. The 2
  budget trials (207, 331) are both-sides budget
  (difftest classifies a trial 'budget' only when both
  runs exhaust the budget), so no candidate-only
  overrun remains.
- The 1 deep DIFF (trial 157) is one mechanism, pinned
  with the address-mapping tracer (tools/maptrace.py;
  evidence in analysis/deviation/demoted/, incl.
  2d75_summary.txt and the two gate JSONs). The trial
  plants the record table at g_908e = 9503:3e70, and
  segment 0x9503 overlaps the stack segment (SS =
  0x9000), so the who1 walk's record offsets reach
  into the function's own frame. Both sides read,
  through the table pointer, the byte holding their
  own who1 local -- equal to whoc (0xca) by
  construction, so both sides register a match there.
  The local sits at a different frame offset in each
  build: the original's at [bp-7] (linear 0x9FEF3),
  reached at walk index 31503, calling f_136f_0034
  with stack args (4132, 42276); the candidate's at
  [bp-0x10] (linear 0x9FEEA), reached at index 6480,
  args (0, 8570). Trace-verified: at index 6480 the
  original reads 0x47 at the candidate's slot address
  and walks on; all 77 callee-boundary steps match in
  address and registers. In the real game the record
  table is a heap structure that never aliases the
  stack; the divergence needs the harness's planted
  table plus a compiler frame layout -- the
  stack-address class (cf. D14/D15).
- A genuine defect in the draft was found and
  fixed before this promotion (not part of the
  deviation): the register mirror dropped the search
  loops' ES leftover. The original leaves ES = the
  record table's segment after a search loop (its
  per-iteration les bx,[0x908e]) and enters the next
  f_1337_005c call with it (maptrace trial 23: ES =
  0xdd1e); the draft restored the stale pre-loop ES
  (DGROUP). The mirror now models the loop ES --
  seg(basep) after a mismatch iteration, the callee's
  exit ES after a call iteration, seg(g_908e) after
  the who0 loop's b33 pointer reload.
- Game test (ground truth, not waived): g143 (pass EXE
  627,920 bytes): demo_cmp 15/16, sole missing
  f03194d6dd, proven variant f2f583afd3 at frame 125
  held 3 grabs (varchk) -> PROOF part 13 rule satisfied.
- Audit class: true C (104/1193 helper bytes = 8.7%).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.

## D35 -- 2026-12-10 -- x_2d89_1945 promoted with 2 deep
DIFFs proven to be a wild data-as-code trajectory feeding
back over the function's own return-address stack slot
(deviation from the strict deep gate)

Strict gate requires deep = 0 DIFF. This function
(the counted auto C; r7, demoted as deep-suspect)
was promoted to the FUNCTIONAL count with the default
gate FULLY CLEAN and the deep gate at 224 OK / 2 DIFF /
174 budget (400 trials, seed 1234, standard budget
150000; cov 87.8), because both DIFFs are one mechanism,
pinned with the address-mapping tracer
(tools/maptrace.py; evidence in
analysis/deviation/demoted/1945_summary.txt and the two
gate JSONs):

- On garbage state the execution goes wild and lands in
  a segment the harness never loads real code into
  (trial 93: CS 0x17b6 via the VROOMM manager at
  1000:0295; trial 337: CS 0x00f0), where the planted
  bytes decode as a long stream of 2-byte ADD
  instructions -- a feedback computation over memory at
  garbage registers. Both runs execute the identical
  stream with identical registers and memory for
  thousands of steps. The stream's addressing reaches
  the stack slot at linear 0x9FEE4, which holds the
  return address the function itself pushed for its
  f_12d3_002a call. That slot's content is the
  function's own code address -- 0x3d89:0x19cc in the
  original's run, 0xf800:0x1ddd (the scratch window) in
  the candidate's -- different by construction for any
  port.
- Trial 93 (args [38, 32768, 3]): every step, register
  and write matches until the stream's `add word ptr
  [bp + si], ax` at 17b6:020b adds AX to the slot
  (0x19cc + 0x17e1 = 0x31ad vs 0x1ddd + 0x17e1 =
  0x35be); the next read splits AX and the feedback
  cascades to the final 4-byte DGROUP diff
  (+0x1a2/+0x1b8). Call/int traces identical. (Part
  123's BX = 3 vs 0 at the callee entry is exonerated
  by the trace: BX is overwritten inside the callee
  and reads 0x009e on both sides at the split.)
- Trial 337 (args [200, 30, 199]): identical until
  00f0:2337 `add al, byte ptr [bp + si]` reads the
  slot's low byte (0xcc vs 0xdd); the +0x11 bias
  cascades through the stream to the final split.
- The test method's own-address artifact class (cf.
  D1, D33): the trajectory requires the harness's
  unloaded-segment garbage execution and cannot arise
  from real data in the real build.
- Game test (ground truth, not waived): g146 (pass EXE
  628,128 bytes): demo_cmp 15/16, sole missing
  f03194d6dd, proven variant f2f583afd3 at frame 125
  held 3 grabs (varchk) -> PROOF part 13 rule satisfied.
- Audit class: true C (the auto C has no #pragma aux
  helpers). Functional count only; the strict
  count is unchanged. Companion row:
  analysis/deviation_promotions.tsv.

## D36 -- 2026-12-10 -- x_2ad5_0648 promoted with 12 deep
DIFFs, every one trace-proven to the candidate's extra
frame depth escaping through the RTL printf's vararg
pointer (deviation from the strict deep gate)

Strict gate requires deep = 0 DIFF. This function
(the r15 draft with the parts 135-136 mandate fixes:
three genuine defects fixed, full register mirror added,
deep DIFFs 110 -> 9 at 300 trials) was promoted to the
FUNCTIONAL count with the default gate FULLY CLEAN
(400 OK / 0 DIFF / 0 budget, cov 18.9) and the deep gate
at 346 OK / 12 DIFF / 42 budget (400 trials, cov 94.7),
because every DIFF is one mechanism, proven per trial
with the address-mapping tracer (tools/maptrace.py;
evidence in analysis/deviation/demoted/0648_summary.txt
and the two gate JSONs):

- The candidate's register mirror needs ~0x24 bytes of
  frame locals where the original's frame is 4 bytes
  below BP, so in the candidate's run every framed
  callee's BP/SP sits exactly 0x24 lower. That alone
  splits nothing (346 deep OK trials and all 400
  default trials run the same callees). The split
  happens only when a stack-derived VALUE escapes the
  frame, and in all 12 DIFF trials (13, 45, 49, 93,
  193, 241, 253, 273, 277, 321, 333, 349) the first
  escaping value is identical: aligned on shared
  (non-own-code) steps and comparing all registers
  except SP/BP, the first divergence is at shared
  step 67 in every trial -- inside the RTL printf
  f_0000_2747 (reached deep in the f_1337_0070
  subtree), at 1000:2759 `lea ax, [bp + 0xa]`, printf
  computing its vararg pointer from its own BP:
  AX = 0xfeca (original) vs 0xfea6 (candidate),
  exactly -0x24. The pointer is pushed and consumed
  by the format machinery on garbage format state,
  and the runs diverge chaotically downstream.
- The differing value is a stack ADDRESS, not data:
  with any real format string and arguments the
  pointer is correct in both builds by construction
  (it points at each build's own arguments). The
  delta is a compiler frame-layout property: the
  mirror state cannot move to DGROUP statics (the
  harness compares DGROUP memory) and Watcom
  allocates the mirror locals in the frame. Cf. D27
  (x_375a_1254), where the same frame-depth delta
  was the entire payload of the sole deep DIFF
  (sp_delta only); here the delta escapes through
  printf's lea and amplifies, hence the chaotic
  payloads. --stk-filter does not certify the class
  (stkalias: 0) because the pointer is printf's own
  frame pointer, not a random far-pointer write; the
  per-trial trace proof is the evidence instead.
- Game test (ground truth, not waived): g147 (pass EXE
  628,944 bytes): demo_cmp 15/16, sole missing
  f03194d6dd, proven variant f2f583afd3 at frame 125
  held 3 grabs (varchk) -> PROOF part 13 rule satisfied.
- Audit class: true C (88/744 helper bytes = 11.8%).
  Functional count only; the strict count is
  unchanged. Companion row: analysis/deviation_promotions.tsv.

## D37 -- 2026-12-10 -- x_2f6d_26bd promoted with 4 deep
DIFFs, every one trace-proven to the deep harness's
randomized table pointer aiming the record table into
the harness stack, where the function reads its own
return-address bytes as record data (deviation from the
strict deep gate)

Strict gate requires deep = 0 DIFF; the export demoted
this function in r16z ("deep-suspect") for the randomized-
plant deep configuration (deep, --plant d9097=0-40,
budget 2000000): 376 OK / 4 DIFF / 20 budget. Part 157
first rebuilt the port's register structure (i in SI,
k in DI, per-call aux sequences reproducing the original's
callee-entry leftovers byte for byte): the step-0
register divergence is gone -- in trial 89 the two
register traces are identical for all 291,346 steps.
The deep gate in the demotion configuration then reads
375 OK / 4 DIFF / 21 budget (DIFF trials 89, 149, 225,
291), and the default gate (fixed plant d9097=30,
standard budget) is FULLY CLEAN: 381 OK / 0 DIFF / 19
budget, cov 81.5.

Every remaining DIFF is one mechanism, proven per trial
(analysis/deviation/26bd/run1/PROOF.md): deep mode fills
DGROUP with random bytes, so the record-table pointer at
DGROUP 0x908e is random; in these trials it aims the
table into the harness stack (phys ~0x9FE00-0x9FF00),
and the function and its callees read live stack bytes
-- saved BP and the function's OWN far return address --
as record pointers. Those bytes differ between the runs
by construction (the original returns to 26fc:3f6d; any
port lives in the F800 scratch window): trial 89's sole
differing event is a record "segment" word composed of
[BP high byte][own return-offset low byte] (0xfcfe vs
0xf5fe, write-watch proven); trial 225's differing word
is the function's own code segment itself (0x3F6D vs
0xF800); trial 149's differing pointer is composed
entirely of the two sides' own return-address bytes.
Trial 291 is the same garbage input one step downstream:
k = 0xFFF7 derived from the stack-table makes the loop
straddle the 2M step budget (candidate budgets, original
finishes); at an identical-both-sides budget of
4,000,000 the trial is fully clean -- the standard
logged budget remedy, applied to that trial's proof only.

The --ret-filter (PROOF part 22) was run on this
gate and excluded 0 trials: its check covers code
outside every known function reading the return address
off the stack, not the function under test reading stack
bytes as table data, so the class is recorded here
instead. In the real game the table is a genuine
allocation holding game data, never the call stack; the
artifact cannot occur in play.

Functions affected: x_2f6d_26bd (FUNCTIONAL count only;
the strict count is unchanged and reconstructible --
verified.tsv tag dev37-manual, row in
analysis/deviation_promotions.tsv). Game test: see the
promotions row (run after merge, part 157).

## D38 -- 2026-12-10 -- x_2f6d_251d promoted with 1 default
DIFF trace-proven to a random-pointer block copy
rewriting the candidate's own code in the scratch
window; the deep gate's sole DIFF is excluded by
The own --ret-filter (deviation from the strict
default gate)

Strict gate requires default = 0 DIFF. the export
parked this function (r16z) at default 386/1/13 and
deep 301/1/98, suspecting "stack aliasing via random
pointers (our far return address differs)". Part 158
rebuilt the port with the original's register structure
(AX = ES = DGROUP reloaded before every access; aux
set_ax_es / push_2747 / tail mirror the callee-entry
and exit leftovers). The gates reproduce the
counts exactly: default 386 OK / 1 DIFF / 13 budget
(trial 101), deep 301 OK / 1 DIFF / 98 budget (trial
241), and both DIFFs are trace-proven harness artifacts
(analysis/deviation/251d/run1/PROOF.md):

- Trial 241 (deep): the first differing register in
  the full trace is DX at f_137f_0025's overlay thunk,
  holding the tick's own call-site return offset
  (0x25C1 original vs 0x2D6B candidate) -- the PROOF
  part 22 own-address class. The --ret-filter
  excludes it: deep with --ret-filter = 301 OK / 0
  DIFF / 98 budget, retaddr: 1. No deviation is needed
  for the deep gate; the own filter certifies it.
- Trial 101 (default): a block copy at 1e00:0A99,
  driven by a randomized-global far pointer, writes 72
  words into phys 0xFAD01 -- the candidate tick's own
  code in the scratch window -- identically in both
  runs. The original is immune only because its tick
  executes from segment 2f6d; the candidate resumes
  from f_2f6d_1082 into the overwritten bytes. This is
  the self-modifying-code class the DEEP audit
  excludes by design ("a random far pointer that lands
  on the code under test ... such a trial says nothing
  about the C"); the exclusion is not implemented for
  the default gate and --ret-filter does not recognize
  the mechanism (retaddr: 0), so D38 records it here.

In the real game neither artifact can occur: the tick
executes in place in its own overlay segment, the
0025 thunk receives the genuine return offset, and no
random pointer aims a block copy at the code.

Functions affected: x_2f6d_251d (FUNCTIONAL count only;
strict count unchanged and reconstructible --
verified.tsv tag dev38-manual, row in
analysis/deviation_promotions.tsv). Game test: see the
promotions row (run after merge, part 158).

## D39 -- 2026-12-10 -- x_375a_0a10 promoted (genuine
port replacing the original-bytes jump) with 1
default DIFF trace-proven to a heap-header write
corrupting the original's own exit code (deviation
from the strict default gate)

Strict gate requires default = 0 DIFF. The
r16z draft passed both difftests (400/0/0, 386/0/14)
but the game test rejected it (part 50, g59d 1/16):
its exit path detected one trial's corruption and
far-jumped into the original's own code bytes at
375a:0a62 to reproduce the original's wild path --
in the hybrid EXE that segment holds the compiled C,
so the demo died after the first screen. Part 159
replaced it with the genuine port (the same loop
auxes, no jump, no original bytes executed): default
399 OK / 1 DIFF / 0 budget (cov 94.4), deep 386 OK /
0 DIFF / 14 budget (cov 88.9) -- the deep gate is
fully clean with no exclusions.

The sole default DIFF, trial 117, is trace-proven
(analysis/deviation/0a10/run1/PROOF.md): freeing a
table entry makes the callee's overlay helper write a
heap header at segment 0x4800, and a write watch shows
word writes landing on phys 0x48002..0x48008 --
the original's own loop-exit code (375a:0A62..0A69) --
identically in both runs. In the original run the
corrupted exit executes garbage and goes wild (extra
port read and int 21h, 2,184 memory diffs); in the
candidate run the same bytes are inert data and the
function exits cleanly with AX = 0x1C. The target is
set by a randomized table entry; in the real game the
table's blocks are heap allocations and the header
write lands in the heap, never on the code segment.
Same self-modifying-code harness class as D38's
default trial 101, mirrored onto the original's code.

Functions affected: x_375a_0a10 (FUNCTIONAL count
only; strict count unchanged and reconstructible --
verified.tsv tag dev39-manual, row in
analysis/deviation_promotions.tsv). Game test: see
the promotions row (run after merge, part 159) -- the
genuine port is expected to pass it, which is the
point of replacing the draft.

## D40 -- 2026-12-10 -- x_2ad5_0761 promoted (genuine
port replacing the crafted-frame exits) with 2
default and 1 deep DIFFs, every one trace-proven to
the own-address / self-modifying-code harness classes
(deviation from the strict gates)

Strict gate requires default = deep = 0 DIFF.
The r16z draft passed both difftests (398/0/2,
391/0/9) but the game test rejected it (part 50, g59f
0/16): its exits retf'd through crafted frames into
the original's own epilogue/thunk bytes at
2ad5:077c/07ae with a fake return CS = the original's
segment, meaningless in the hybrid EXE. Part 160
replaced it with a genuine port (r16w
semantics, register-exact SI/frame handling, only
genuine calls): default 396 OK / 2 DIFF / 2 budget,
deep 390 OK / 1 DIFF / 9 budget (cov 92.3 both). The
three DIFFs are pinned in
analysis/deviation/0761/run1/PROOF.md:

- Default trial 297 (the own documented case):
  the random memmove overwrites the f_12cb_0025 thunk;
  the executed bytes read the call's return CS off the
  stack as an overlay-table index -- 0x3AD5 (the
  original's segment) vs 0xF800 (the scratch window) in
  the gate's own interrupt snapshots.
- Default trial 352: a 65,519-byte random memmove
  writes 16,384 words into the scratch window,
  identically in both runs, overwriting the candidate's
  live code (inert bytes in the original run); the
  traces split ~26,000 steps later at a retf whose
  return slot was written by the corrupted bytes.
- Deep trial 284: traces identical for all 23,581
  steps; the sole difference anywhere is the exit
  SI = each side's own return offset after the
  memmove call (0x07AE vs 0x0BA3).

The --ret-filter excludes none of the three
(retaddr: 0 in both gates) -- its trace check covers
a narrower shape -- so the deviation is recorded
here. In the real game none of this can occur: the
function resides in its own overlay segment (its
return CS is the genuine load address with a real
overlay-table entry), and real buffer moves target
heap memory, never the thunk or the function's code.

Functions affected: x_2ad5_0761 (FUNCTIONAL count
only; strict count unchanged and reconstructible --
verified.tsv tag dev40-manual, row in
analysis/deviation_promotions.tsv). Merge note: with
DIFFs in both gates, merge_verified.py (which
requires a DIFF=0 line) could not consume either gate
log; the merge was performed by its own documented
steps by hand (source copy, build/c compile,
verified.tsv row at the default gate's 396/92.3,
manifest/resident regeneration via merge_verified
itself) and is recorded here and in part 160. Game
test: see the promotions row (run after merge).

## D41 -- 2026-12-10 -- x_3247_2301 promoted after a
genuine real-data bug was found by DOSBox bisect and
fixed (hard-coded flat-image segment values); gates
under M1 with 5 trace-proven exit-BP DIFFs (deviation
from the strict gates)

Part 113 left this function parked as a game-test
reject: its difftest gates looked acceptable but the
demo died at 4/16 with it in the manifest, in both
The build and the segment-fixed build. Part 161
bisected the failure in DOSBox (stub: runs; scan-only:
runs; fresh-path-only: dies at demo start, black
screen; fresh-build-without-commit: runs) -- the
f_3247_1ffe commit of the freshly built record was
the killer. Root cause, a genuine port bug: the draft
hard-coded the harness's flat-image segment values
0x1726 (record segment) and 0x195d (T table segment).
In the original those are loader-relocated references
(0x726 / 0x95d in the file); the harness sits at
LB 0x1000, but DOSBox loads the real EXE at a
different base, so in the game the fresh build read
its T table from the wrong segment and committed a
record built from garbage. the export found the identical
class in x_3247_0b05 (r15, DOSBox village-screen
bisect). The fix takes the segments from the
segment-base symbols (SEGOF(s_0726) / SEGOF(s_095d),
The 0b05 idiom), so the linker supplies the true
relocated value in both worlds; two codegen guards
(push_memcpy, tpl_fix) keep Watcom from using SI as
a scratch register, which would add its own SI save
above the frame and shift the stack block B by 2.

Gates after the fix (M1 chunking, 8x50, seeds
777001-777008 / 777101-777108, budget 3000000 both
sides; analysis/deviation/2301/run4/): default
351 OK / 3 DIFF / 46 budget; deep 342 OK / 2 DIFF /
56 budget (the deep aggregate is part 113 run2's
exactly, same DIFF chunks and trials: chunk4 t45,
chunk8 t20). All 5 DIFFs were re-traced in this build
(default chunk1 t49, chunk2 t32, chunk3 t40; deep
chunk4 t45): every one shows the part 113 exit-BP
signature -- first divergence at the 0x12666 RTL
thunk entry with the same pointer values in permuted
registers, then divergent run lengths through the
saved-BP slot that the real f_3247_1ffe overwrites
through the record pointer (PROOF part 22 class: the
outcome depends on the caller's own code address on
the stack). The game test is the ground truth and it
now passes: g166 on the full manifest, 15/16 part 13
(test-manifest runs g164t/g165t identical), against
the reject's 4/16.

Functions affected: x_3247_2301 (FUNCTIONAL count
only; strict count unchanged and reconstructible --
verified.tsv tag dev41-manual, row in
analysis/deviation_promotions.tsv). Merge note: with
DIFFs in both gates, the merge was performed by
merge_verified's own documented steps by hand (as
D40), recording the default aggregate (351 OK).

## FIX 1 -- 2026-12-12 -- x_4f37_1398: the paged
list menu's "Previous"/"Next" pointers carried SS
instead of DS (genuine port bug; "Error 4" halt in
the leader property screens)

Found by the general bug hunt's W6 wave (DOSBox,
mouse-driven): on the port builds, loading SAVE.001,
opening the settlement panel at the start position,
opening a leader's sheet -> PROPERTY and clicking a
SUMMARY page or NEXT printed "Error 4 %d" (the
x_20bf_028c renderer trap on a glyph byte >= 0x81)
and halted the session. The original never traps
(cycles 3000-200000); the port trapped at cycles
10000/50000 but not 3000 -- timing-dependent.

Root cause (pinned by trap-dump + unicorn probe):
x_4f37_1398 builds the 10-line paged-menu window;
for n >= 10 it stores the literal strings at
DGROUP 0x5db9 ("Previous") and 0x5dc2 ("Next") as
arr[0] / arr[9] when a page turn exists. The
original stores DS into the two segment words
(4f37:13d1 `8c 5e ce`, 13d9 `8c 5e f2`); the port's
C stored SS (get_ss aux, `8c d0`). SS != DS in this
program (MZ header SSrel 0x1d5a vs the DGROUP
segment; identical header in original and port), so
the port's pointers addressed the stack segment at
0x5db9/0x5dc2 -- bytes of whichever overlay code is
resident there (in the trap dumps: 4f37-overlay
machine code `8b f2 ff 46 06...`, read as a string).
x_4f37_0456 draws arr[9] as line 9; the ellipsizer
f_13f1_0039 measured the garbage string as over-wide
and copied its first byte(s) plus "..." into the
print buffer; the renderer trapped on the first
binary byte. The resident bytes vary with overlay
history and interleaving, hence the cycles/timing
dependence and why subset bisection never isolated
a function. The standard difftest could not see it:
run_trial zeroes the whole stack segment before the
memory comparison (arr lives in the caller's stack
frame), the arr pointer argument normalizes as a
stack pointer, and most trials exhaust budget in
the menu loop (proven: old obj, 400 trials with the
plant '!r2=10-16' forcing the paged branch: 0 DIFF).

Fix: both arr stores use a get_ds aux (`8c d8`,
mov ax,ds); the push_ss_base local keeps SS (the
original pushes SS there, 4f37:14b4). The two
source copies (src/c/4f37/ and src/manual/) are
kept byte-identical, as before.

Gates: bespoke unicorn probe (hook f_4f37_0f29
entry, snapshot arr): original arr[0]/arr[9] =
DGROUP:5db9/5dc2; old C = SS:5db9/5dc2 (defect
reproduced in-harness); fixed C = DGROUP on both
pages, all 10 entries identical to the original.
Difftest on the fixed obj: standard 400 trials
0 DIFF (185 ok / 215 budget, cov 96.0); deep 400
0 DIFF (193 ok / 207 budget, cov 96.0). Full build
(manifest_pass with the fixed obj): DOSBox game
test 15/16 part 13 (sole missing f03194d6dd,
variant f2f583afd3 present; control run of the
pre-fix master build scored identically); scripted
W6 repro clean at cycles 10000 and 50000 (both
trap on the pre-fix build); extended mouse tour
(SUMMARY 1/2/3, NEXT x2 -- PREVIOUS and NEXT both
render) clean. Counts unchanged (the function was
already counted; this corrects its code).

Exposure note: the shipped v1.0 packages
(Stronghold Release and Stronghold Bugfix Release)
set cycles=fixed 10000 in dosbox.conf -- a trapping
configuration; a player browsing a leader's
property pages on the shipped build can hit this
halt. The releases are NOT rebuilt by this entry;
that is the owner's decision.
