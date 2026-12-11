# x_2f6d_26bd deep-gate DIFF trials -- mechanism proof (part 157)

Gate configuration (the one the export demoted the function under, demoted.tsv
2026-12-02): deep, --plant d9097=0-40 (randomized record count), budget
2000000, 400 trials. Result with the part-157 register-structure port:
375 OK / 4 DIFF / 21 budget (DIFF trials 89, 149, 225, 291). The
draft scored 376/4/20 in the same configuration with a step-0 register
divergence; the port's register traces are now IDENTICAL to the original
for every step of every traced trial (trial 89: 291,346 steps, first
"divergence" at the trace end). The 4 remaining DIFFs are one mechanism:

Deep mode fills DGROUP with random bytes, so the record-table far pointer
at DGROUP 0x908e and the count at 0x9097 are random. In these trials the
table pointer aims the "record table" INTO THE HARNESS STACK (the runs'
stack sits at phys ~0x9FE00-0x9FF00). The function (and its callees, which
run for real) therefore read LIVE STACK BYTES as record data -- including
the bytes of the function's OWN far return address and its callers' saved
registers. Those bytes differ between the two runs by construction: the
original lives at 2f6d (loaded 3f6d) and returns to offset 0x26fc; any
port lives in the F800 scratch window and returns to a different offset.
No port at any address but the original's own can present the same bytes.

Per trial (probes: /tmp/callprobe.py, /tmp/callprobe2.py, /tmp/recwatch.py
during the session; firstdiv.py for step traces):

- Trial 89: sole differing event is f_136f_0034 entry #1906 with record
  pointer (off 0xfa00, seg 0xfcfe) vs (off 0xfa00, seg 0xf5fe). A write
  watch on the record bytes (phys 0x9FEE9) shows them being written by
  the function's own lcall (return offset 0x26fc / candidate 0x2cf5 at
  0x9FEEC) and by a callee prologue pushing BP=0xfefa (456d:05db at
  0x9FEEA): the "segment" word 0xfcfe/0xf5fe is literally
  [high byte of saved BP][low byte of own return offset].
- Trial 225: differing f_136f_0034 arg (16237, 0) vs (63488, 0):
  16237 = 0x3F6D is the original's own loaded segment; 63488 = 0xF800 is
  the candidate scratch segment. The word read as data is the function's
  own code segment from its return address on the stack.
- Trial 149: first differing f_136f_0034 arg at entry #4092: pointer
  (off 0x6d26, seg 0x003f) vs (off 0x002c, seg 0x00f8) -- both composed
  entirely of the respective side's own return-address bytes
  (26fc:3f6d / 2cf5:f800) read at a stride-shifted offset.
- Trial 291: no f_136f_0034 ARG differs in the common prefix; the runs
  diverge only in total steps. firstdiv shows identical out-of-code
  traces for all 111,423 candidate steps; the inner loop runs with
  k = 0xFFF7 (a count f_2f6d_0894 derived from the same stack-table
  garbage), and the candidate's marginally longer per-iteration code
  straddles the 2,000,000-step budget the original fits. At an
  identical-both-sides budget of 4,000,000 the trial is fully clean
  (res ok, diffs []) -- the standard logged budget remedy.

The own --ret-filter (PROOF part 22) was also run on this gate: it
excluded 0 trials (retaddr: 0) -- its trace check covers code OUTSIDE
every known function reading the return address off the stack, not the
function under test (or its callees) reading stack bytes as table data,
so this class needs the deviation recorded in CHANGES.md (D37).

In the real game the table at DGROUP 0x908e is a genuine allocation whose
contents are game data, never the call stack; the artifact cannot occur.
