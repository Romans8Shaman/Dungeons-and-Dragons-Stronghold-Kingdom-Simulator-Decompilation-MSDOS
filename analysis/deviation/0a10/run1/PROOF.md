# x_375a_0a10 default-gate trial 117 -- mechanism proof (part 159)

Genuine port (the r16z loop auxes, WITHOUT his exit wild-path
reproduction): default 399 OK / 1 DIFF / 0 budget (cov 94.4), deep
386 OK / 0 DIFF / 14 budget (cov 88.9) -- deep fully clean. The sole
default DIFF is trial 117, the own documented case (draft comment
in src/manual_wip/x_375a_0a10.r16z.c):

During the trial, freeing one of the table entries takes the callee's
overlay helper (segment 1000, offsets 0x1664-0x1789) through a header
write at segment 0x4800: a write watch on phys 0x48000..0x48009 during
trial 117 records, IDENTICALLY in both runs, word writes to phys
0x48002 (val 0), 0x48004 (val 0x4800), 0x48006 (val 0x4800) and
0x48008 (val 0x7E80). Physical 0x48002..0x48009 is the original's own
loop-exit code (375a:0A62..0A69: cmp byte [bp-1],8 / jb / leave /
retf). In the original run those are live code bytes: overwritten with
the header values (00 00 00 48 00 48 80 7e ...), the "exit" executes
garbage, falls through into x_375a_0a6a and goes wild -- the gate diff
shows the original's trace gaining an ('in', 18432, 1) port read and
an int 21h the candidate never executes, exit AX 0 vs the candidate's
clean 0x1C, and 2,184 downstream memory diffs. In the candidate run
the identical writes land on the inert original-segment copy in its
memory (the candidate's own exit code is in the F800 scratch window),
so the candidate exits cleanly.

The write target is decided by a randomized table entry (default gate
randomizes the function's read globals, nglob = 1219); in the real
game the table holds genuine heap blocks whose segments are heap
segments, and a free's header write lands in the heap -- never on the
375a code segment, which is not heap memory. The trial is the
self-modifying-code harness class of part 158 trial 101 (a random
pointer makes a run rewrite code it is about to execute; the other run
holds the same bytes as inert data), here hitting the original's code
rather than the candidate's. It says nothing about the C.

The r16z draft "passed" this trial only by detecting the
corruption and far-jumping into the original's own corrupted bytes at
375a:0a62 to reproduce the wild path -- which is why the game test
rejected it (part 50, g59d 1/16: in the hybrid EXE segment 375a holds
the compiled C, not the original bytes). The genuine port drops that
machinery entirely; D39 records the deviation for trial 117.
