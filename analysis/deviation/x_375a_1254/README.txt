x_375a_1254 deviation evidence (D27, part 136)

Default gate (default.json): 300 OK / 0 DIFF / 0 budget, cov 39.2 -- fully clean.
Deep gate (deep.json): 288 OK / 1 DIFF / 11 budget, cov 86.3.
The sole deep DIFF is trial index 300 (bisection: clean through 300
trials, DIFF appears at 301). Its entire diff payload is
[('sp_delta', -56, -88)]: traces, memory, registers and error state
are identical on both sides. The residual SP at the harness stop
differs by exactly 32 bytes, which is exactly the candidate's extra
frame depth (original frame below the return address: push bp +
sub sp,4 + push si = 8 bytes; candidate: push bp + Watcom push si/di
+ sub sp,0x1e + rm_save_sidi = 40 bytes; 40-8 = 32). The stop in
this trial is reached through a wild return inside the garbage-list
subtree of f_375a_0718, whose residual SP necessarily includes the
caller's frame depth. In the real game the function returns to its
real caller normally; the walk, the frees and the f_375a_1133 call
are identical. Address-identity artifact class (frame depth), not a
behaviour difference.

The port also fixes the register-leftover layer of the r10
draft with a full mirror (see the source header): SI carried as the
previous freed segment word, BX/DX = p_off and AX = or-result at
f_375a_0718, AX = DGROUP at f_375a_1133, DI/DX/CX capture chains,
push-first argument staging.
