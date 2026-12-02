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
