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
