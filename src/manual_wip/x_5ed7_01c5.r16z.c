/* sks: ret=void near=0 */
/* PARKED (part 97): the C-store rewrite below passes
   the deep test (347/0/53) and the 40-trial smoke, but
   the default 400-trial difftest fails deterministically
   on one trial (i = 50911): inside the FIRST
   f_5ed7_0000 call, its int 33h trace field (CX) is 4
   on the original side and 1 on this side, although
   the compiled prologue is byte-identical to the
   through that call and the entry state is the same.
   The divergence sits inside the callee's mouse
   dispatcher path (f_12a6_0025) and was not
   root-caused within a reasonable budget; the
   byte-exact store dance (which also preserves the
   callee's exit CX in the original's own push/pop
   rhythm) is evidently load-bearing through a channel
   the traces do not expose. The hybrid stands. */

/* x_5ed7_01c5 true-C rewrite: f_5ed7_009b(i), then
   fill the 9 dwords at s_095d + 0x4230 + i * 12 with
   f_5ed7_0000() (one call each, in order). i in SI
   as in the original. The hybrid stored each
   result through a 27-byte byte-coded helper (nine
   of them, 243 bytes); here the stores are plain C
   far-pointer writes, the address formed from the
   s_095d segment symbol so the harness's relocation
   applies. Watcom's store sequence parks the result
   low word in CX and the segment in AX, so after
   each store pins restore the
   original's register aftermath (AX = result lo,
   DX = ES = the table segment); BX
   = i * 12 and ES already match. The 009b call keeps
   the push009b (the original pushes SI and
   calls with AX = the entry AX). */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_095d[];
extern u32 FN f_5ed7_0000();
extern int FN f_5ed7_009b();
void push009b(void);
#pragma aux push009b = 0x56 0x31 0xc0 modify exact [sp ax];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void ax_from_cx(void); /* mov ax,cx: AX = the result low word Watcom parked in CX */
#pragma aux ax_from_cx = 0x8b 0xc1 modify exact [ax];
void dx_from_es(void); /* mov dx,es: DX = the table segment (ES holds it after the store) */
#pragma aux dx_from_es = 0x8c 0xc2 modify exact [dx];
#define F(o) { u32 v = f_5ed7_0000(); *(u32 FAR *)((u8 FAR *)s_095d + o + rm_get_si() * 12) = v; ax_from_cx(); dx_from_es(); }
void FN x_5ed7_01c5(volatile int i)
{
  rm_save_si();
  rm_set_si(i);
  push009b();
  f_5ed7_009b(); drop2();
  F(0x4230) F(0x4234) F(0x4238) F(0x423c) F(0x4240) F(0x4244) F(0x4248) F(0x424c) F(0x4250)
  rm_rest_si();
}
