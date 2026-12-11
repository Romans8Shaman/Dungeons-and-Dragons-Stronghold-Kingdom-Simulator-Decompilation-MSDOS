# x_2ad5_0761 gate DIFF trials -- mechanism proofs (part 160)

Genuine port (r16w semantics; SI/frame register-exact; NO
crafted frames, NO jumps into original bytes -- the r16z exits
retf'd through the original's epilogue/thunk bytes at 2ad5:077c/07ae
with a fake return CS, which is why the game test rejected it,
part 50 g59f 0/16):

- default: 396 OK / 2 DIFF / 2 budget, cov 92.3 (trials 297, 352)
- deep:    390 OK / 1 DIFF / 9 budget, cov 92.3 (trial 284)

All three DIFFs are the own-address / self-modifying-code harness
classes; each is pinned below. The --ret-filter was run on both
gates and excluded none of them (retaddr: 0) -- its trace check is
narrower than these shapes, so D40 records the deviation.

## Trial 297 (default) -- the executed thunk bytes read the return CS

the export documented this trial in the r16z draft itself: the random
pointer's memmove overwrites the f_12cb_0025 thunk region; the
original then executes the moved bytes as code, and that path (via
x_220a_0000) reads the call's return CS word off the stack and uses
it as a table index (bx = cs*4; push [bx+0x13e]/[bx+0x140]). The gate
diff shows it directly: the interrupt snapshots are identical except
one register holding 15061 (0x3AD5 = LB+0x2AD5, the original's own
segment) on the original side vs 63488 (0xF800, the scratch window)
on the candidate side, after which the paths through the overwritten
bytes diverge (int 22 vs int 16 ordering, different int 51 args).
In the real game the function sits in its own overlay segment, the
return CS is that segment's genuine load address, and the overlay
manager's CS-indexed table has its real entry; the thunk is also
never overwritten by a buffer move, because real buffers are heap
memory, not the resident code segment.

## Trial 352 (default) -- giant random memmove rewrites the candidate's live code

Args (5, 62288, 65534): p = F350:0005, n-15 = 65519 bytes moved from
F350:0005 to F351:0000. maptrace write watch: the memmove
(0000:2685) makes 16,384 writes into phys 0xF8000..0xFFFFF --
IDENTICALLY in both runs -- covering the candidate's live code
(it sits at 0xF8B40 in this configuration). The register traces stay
identical for ~26,000 further steps (the moved bytes at the executed
offsets happen to act equivalently), then split at a retf whose
return slot was last written by genuine code at 317e:0004 on the
original side vs by the candidate's corrupted bytes at F800:0BA6
(its own post-call code, overwritten by the move). In the original
run the same 16,384 writes hit only the inert scratch-window copy.
Same class as part 158 trial 101 / part 159 trial 117: a random
pointer makes one run rewrite code it later executes.

## Trial 284 (deep) -- sole diff is the exit SI = own return offset

Args (28387, 4163, 65535): another giant move (65,520 bytes).
firstdiv: the two register traces are IDENTICAL for all 23,581
out-of-code steps, and the final register comparison differs in
exactly one word: SI = 0x07AE (original) vs 0x0BA3 (candidate) --
each side's own return offset after the memmove call (2ad5:07AE is
the original's add sp,0xa after its lcall; 0xBA3 is the candidate's
corresponding scratch offset), left in SI by the executed thunk
path. A port at any other address produces a different word there;
the value is the function's own code address, the PROOF part 22
class in its purest form.
