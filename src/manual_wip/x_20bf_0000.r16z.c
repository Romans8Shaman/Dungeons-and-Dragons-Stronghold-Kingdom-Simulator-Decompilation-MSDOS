/* sks: ret=ax near=0 */
/* r16z + hand fix: copy a w x h block: h times f_0000_261e(d, s, w) (memcpy), then
   d += w and s += 0x140 (one 320-byte screen row). As in the original, w is in SI and the row
   counter in DI (seen by the callee); the argument offsets are updated in place; AX ends 0.
   Hand fix: Watcom's C call loaded each far-pointer argument through AX, so the callee saw
   AX = doff instead of the original's AX = row count (mov ax,di before dec di). The call is
   now made exactly as the original does it: an aux helper pushes the arguments from memory
   (push si; push [bp+8]; push [bp+6]; push [bp+0c]; push [bp+0a]) without touching AX, then
   a no-argument C call emits the bare lcall, then drop10 does the add sp,0xa cleanup and
   bump does the in-place offset updates (add [bp+0a],si; add word [bp+6],0x140).
   PARKED (not a codegen divergence): with this fix the compiled body is instruction-for-
   instruction identical to the original loop, and scores default ok=220 DIFF=13 budget=167,
   deep ok=204 DIFF=4 budget=192 (cov 100.0 / 89.3). Every remaining DIFF trial is a wild-copy
   trial: the random far destination makes f_0000_261e memcpy tens of KB per row over its own
   code at phys 0x1261e..0x12642 (12 of 13 default DIFFs, all 4 deep DIFFs; verified per-trial
   from the args), after which the original executes copied data as code and the outcome
   depends on the implementation's own code/stack addresses; the one other default DIFF
   (trial 350, dst seg 0x8c00) overwrites the call stack (phys 0x90000..0x9ff00) instead.
   Deep's self-corruption exclusion does not catch these: it only watches this function's
   own segment window and the scratch window, not the callee's segment-0 code or the stack. */
#include "ghidra.h"
extern void FN f_0000_261e();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
/* mov si,[bp+0e]; mov di,[bp+10] */
void ld_sidi(void);
#pragma aux ld_sidi = 0x8b 0x76 0x0e 0x8b 0x7e 0x10 modify exact [];
/* mov ax,di; dec di */
u16 di_post_dec(void);
#pragma aux di_post_dec = 0x8b 0xc7 0x4f value [ax] modify exact [ax];
/* push si; push word [bp+8]; push word [bp+6]; push word [bp+0c]; push word [bp+0a] */
void pushargs(void);
#pragma aux pushargs = 0x56 0xff 0x76 0x08 0xff 0x76 0x06 0xff 0x76 0x0c 0xff 0x76 0x0a modify exact [sp];
/* add sp,0xa */
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
/* add [bp+0a],si; add word ptr [bp+6],0x140 */
void bump(void);
#pragma aux bump = 0x01 0x76 0x0a 0x81 0x46 0x06 0x40 0x01 modify exact [];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 FN x_20bf_0000(u16 so, u16 ss, u16 doff, u16 ds_, u16 w, u16 h)
{
  save_sidi();
  ld_sidi();
  while (di_post_dec()) {
    pushargs();
    f_0000_261e();
    drop10();
    bump();
  }
  rest_sidi();
  return rd_ax();
}

/* MANDATE RUN (2026-12-09, part 108): gates reproduced exactly (default
   220/13/167, deep 204/4/192). The per-trial analysis in the header
   above stands; firstdiv spot traces (default 29, 350; deep 69) confirm
   every sampled DIFF is the wild-copy class -- divergence only after the
   copy overwrites the callee's own code or the call stack
   (analysis/deviation/20bf0000/run1/). Promoted under CHANGES.md
   deviation D8 into the FUNCTIONAL count only. */
