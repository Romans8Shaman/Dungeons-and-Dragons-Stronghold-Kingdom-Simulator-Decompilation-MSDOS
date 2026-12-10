x_1ed2_0573 deviation evidence (D28, part 139)

Default gate (default.json): 300 OK / 0 DIFF / 0 budget, cov 31.7
-- fully clean.
Deep gate (deep.json): 239 OK / 7 DIFF / 54 budget, cov 90.2.
All 7 DIFF trials were enumerated (driver printed every trial's
diff payload) and every difference is exactly +/-32, the
candidate's extra frame depth (original frame below the return
address: push bp = 2 bytes; candidate: push bp + push si/di +
sub sp,0x1c = 34 bytes; 34 - 2 = 32):

  trial 109: sp_delta only (-74 vs -106)
  trial 133: bp 65236 vs 65204, sp_delta -36364 vs -36460
  trial 185: sp_delta only (-88 vs -120)
  trial 225: bp -32, sp_delta -32, one memory byte at 0x2592c
             191 vs 159 (a stored stack-address byte, -32)
  trial 245: bp -32, sp_delta -32
  trial 261: both sides die with an invalid instruction in the
             same wild segment 0x97a2, IP 0x83df vs 0x83bf (-32)
  trial 289: bp -32, one memory byte at 0x9fffa 180 vs 148 (-32)

Call/int traces are otherwise identical; all divergences occur
inside wild executions of the f_12d3_002a / f_1337_0070 subtrees
on planted garbage globals, where a stack-derived value (frame
pointer, return-address slot, or an address computed from them)
escapes into BP, a stored byte, or a jump target. Address-
identity (frame-depth) artifact class, as D27. In the real game
the function is called with valid state and returns normally;
the game test is the ground-truth check.

The port also fixes the register-leftover layer of the auto C
with a full mirror (see the source header): DX = the computed
third argument and AX = the imul low word at f_12d3_002a
(the auto C's sole traced deep DIFF before the mirror), AX =
DGROUP at f_1337_0070, capture chains for the rest.
