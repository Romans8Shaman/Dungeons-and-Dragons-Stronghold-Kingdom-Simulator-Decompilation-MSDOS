# x_2f6d_251d gate DIFF trials -- mechanism proofs (part 158)

Port: r16z draft + a register-structure mirror (the original
reloads AX = ES = DGROUP before every global access and reaches every
callee with those leftovers; set_ax_es / push_2747 / tail aux sequences
reproduce the entry state at each call and at both exits). Gates at 400
trials, header plants (d8990=0, counters in real ranges):

- default: 386 OK / 1 DIFF / 13 budget, cov 95.2 (DIFF = trial 101)
- deep:    301 OK / 1 DIFF / 98 budget, cov 97.6 (DIFF = trial 241)
  (both counts identical to the own parked footer numbers)

## Trial 241 (deep) -- own return IP in DX; excluded by the ret-filter

firstdiv/maptrace (tools/maptrace.py, full traces): the two runs are
register-identical until f_137f_0025's body. That callee is an overlay
thunk: its entry pops the far return address, keeping the OFFSET in DX,
and far-jumps to the real body (4a95:1929). The first differing register
anywhere is DX at that jump: 0x25C1 (original) vs 0x2D6B (candidate) --
the tick's own call-site return offset, which cannot be equal for a
port living in the F800 scratch window. The body later returns through
the overlay manager with the caller segment in the IP slot; on this
trial's randomized deep memory the manager's return lands in data on
both sides (the original slides in data at 1234:3F6D and budgets; the
candidate lands at 1234:F800 and finishes) -- which side "wins" is
decided entirely by the own-address word. The --ret-filter
(PROOF part 22, built for exactly this class) excludes the trial:
deep gate with --ret-filter = 301 OK / 0 DIFF / 98 budget, retaddr: 1
(deep_retfilter.json).

## Trial 101 (default) -- random-pointer block copy rewrites the code under test

firstdiv: register traces identical for all 32,185 out-of-code steps;
the original then finishes, the candidate runs 63,086 steps (extra
int 21h, wrong exit BP/SP). maptrace full traces + write watch pin it:
a block-copy routine at 1e00:0A99 writes 72 words into phys
0xFAD01..0xFAD90 -- IDENTICALLY in both runs (same writer, same values).
0xFAD01 is inside the scratch window: it is the candidate tick's own
code (window offset 0x2D01+, i.e. obj offsets 0x51+), overwritten with a
byte-shifted copy of code bytes. In the original run the identical copy
lands on the inert scratch-window copy of the candidate code (the
original executes its tick from segment 2f6d and never reads those
bytes); in the candidate run the copy corrupts the code being
executed, so when f_2f6d_1082 returns, the tick resumes in shifted
garbage (fad0e: 8810 048e c026... = the copied bytes) and wanders into
an extra DOS call and a wrong exit. The destination pointer comes from
the trial's randomized globals (default gate nglob = 42 randomized
globals); the copy says nothing about the C. This is the class
The DEEP audit excludes by design ("a random far pointer that
lands on the code under test makes either side rewrite its own
instructions; such a trial says nothing about the C, so it is not
counted", difftest.py DEEP audit comment) -- the exclusion is only
implemented for deep mode, and --ret-filter does not recognize the
mechanism (default gate with --ret-filter: 386/1/13, retaddr: 0;
default_retfilter.json), so the default-gate trial is covered by the
deviation recorded in CHANGES.md (D38) on the strength of this proof.
In the real game no random pointer exists: the copy's destination is a
genuine game buffer and the tick's code is never a copy target.
