/* sks: ret=ax near=0 */
/* r16z: n times over bytes of p: a nonzero byte becomes v when random(0x100)
   (f_1337_005c, AL) <= t, else 0. As in the original the counter is in SI (seen by the callee),
   the pointer offset is advanced in place, and AX ends as the counter's last value (0).
   Hand fixes vs r16z, to match the original's register state and instruction count:
   - the original reads *p with cmp byte es:[bx],0, leaving AX = the pre-decrement counter
     at the f_1337_005c call; rd_p loads AL, so AX is restored with lea ax,[si+1] (fix_ax).
   - the write-0 path uses wr_p0 (mov byte es:[bx],0, as in the original) instead of
     passing 0 in AL (which also left AL=0 where the original keeps the random byte).
   - do/while form so Watcom puts the counter test at the loop bottom, as in the original. */
#include "ghidra.h"
extern u8 FN f_1337_005c();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
/* mov si,[bp+0a] */
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x0a modify exact [];
/* mov ax,si; dec si */
u16 si_post_dec(void);
#pragma aux si_post_dec = 0x8b 0xc6 0x4e value [ax] modify exact [ax];
/* les bx,[bp+6]; mov al,es:[bx] */
u8 rd_p(void);
#pragma aux rd_p = 0xc4 0x5e 0x06 0x26 0x8a 0x07 value [al] modify exact [al bx es];
/* les bx,[bp+6]; mov es:[bx],al */
void wr_p(u8 v);
#pragma aux wr_p = 0xc4 0x5e 0x06 0x26 0x88 0x07 parm [al] modify exact [bx es];
/* les bx,[bp+6]; mov byte ptr es:[bx],0 */
void wr_p0(void);
#pragma aux wr_p0 = 0xc4 0x5e 0x06 0x26 0xc6 0x07 0x00 modify exact [bx es];
/* inc word [bp+6] */
void inc_p(void);
#pragma aux inc_p = 0xff 0x46 0x06 modify exact [];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
/* lea ax,[si+1]: AX = pre-decrement counter (SI is already decremented) */
void fix_ax(void);
#pragma aux fix_ax = 0x8d 0x44 0x01 modify exact [ax];
#pragma disable_message(202)
u16 FN x_223c_0879(u8 FAR *p, u16 n, u8 v, u8 t)
{
  save_si();
  ld_si();
  if (si_post_dec()) {
    do {
      if (rd_p()) {
        fix_ax();
        if (f_1337_005c(0x100) <= t) wr_p(v); else wr_p0();
      }
      inc_p();                       /* p's offset, in place */
    } while (si_post_dec());
  }
  rest_si();
  return rd_ax();
}

/* MANDATE RUN (2026-12-09, part 109): gates default 260/4/136, deep
   252/1/147. All 5 DIFF trials traced with tools/firstdiv.py: wild-write
   trials whose runs escape into corrupted/fill memory identically for
   tens of thousands of steps before splitting in the runaway
   (analysis/deviation/0879/run1/). Promoted under CHANGES.md deviation
   D9 into the FUNCTIONAL count only. */
