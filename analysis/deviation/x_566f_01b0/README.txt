x_566f_01b0 deviation evidence (D29, part 141)

Default gate (default.json): 201 OK / 1 DIFF / 98 budget,
cov 98.6. Deep gate (deep.json): 172 OK / 0 DIFF / 128 budget
-- FULLY CLEAN with all real code.

The sole default DIFF is trial 46 (args ids=000a:0e73,
names=8000:8800, n=56, side=16; the r16z footer records
the same trial as "not explained"). It is now explained, byte
for byte:

- In the second (marking) loop, one iteration's name pointer
  is a planted wild pointer into the function's OWN code:
  both runs execute the marker store `mov byte es:[bx],0x40`
  (original at 566f:0379) writing the byte 0x40 to linear
  address 0x66a40 (verified by a write hook in both runs;
  the candidate performs the identical write from its own
  marker store).
- In the original's run, 0x66a40 is the displacement byte of
  the `ja 0x37f` instruction at 566f:034f. Overwriting the
  displacement (0x2e) with 0x40 changes the jump target to
  0x351 + 0x40 = 0x391, the function's `leave` instruction.
  When the ja is next taken (iteration 27), control reaches
  `leave` directly (verified: leave's predecessor PC is the
  ja at 0x34f; the pop di / pop si at 0x38f/0x390 never
  execute; SP/BP stay balanced; the saved SI/DI stack slots
  are never overwritten -- the only writes covering them are
  the prologue pushes). The original thus "returns" with
  SI = 27 (the live loop counter) and DI = 56 (the first
  loop's leftover), its remaining marker writes never
  happen (the 26 memory diffs are exactly the candidate's
  later marker bytes).
- In the candidate's run the same absolute address is inert
  memory (the candidate's code lives in the harness scratch
  segment), so the candidate completes the loop normally
  and restores SI/DI.

A self-modifying-code accident of the harness's address
layout on a planted wild pointer: the address-identity
artifact class. In the real game names[] point to real
name strings, never into the code segment. The deep gate,
where every callee is real code, is fully clean.
