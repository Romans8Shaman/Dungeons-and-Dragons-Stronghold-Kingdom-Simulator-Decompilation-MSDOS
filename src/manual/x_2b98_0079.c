/* sks: ret=al near=0 */
/* x_2b98_0079: 1 when word p[1] > 0x14 and byte p+0x25 != 1, or word p[0] (signed) is outside
   0..0xd2; else f_1408_002a(p). The original compares memory directly and never touches AX, so
   the callee and the early-out see the caller's AX (only AL=1 is set on the early-out): entry AX
   is pushed/popped around the tests. Returns go through retf_leave (pop bp; retf inline) so the
   epilogue is the original's plain pop bp; retf with SP as the callee left it -- Watcom's own
   epilogue would resync SP from BP (it cannot track the push/pop ax helpers), which the
   original does not do. */
#include "ghidra.h"
extern u8 FN f_1408_002a();
void set_al(u8 v);
#pragma aux set_al = parm [al] modify exact [];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void push_ax(void);
#pragma aux push_ax = 0x50 modify exact [sp];
void pop_ax(void);
#pragma aux pop_ax = 0x58 modify exact [ax sp];
void retf_leave(void);
#pragma aux retf_leave = 0x5D 0xCB modify exact [sp];
u8 FN x_2b98_0079(int FAR *p)
{
  push_ax();
  if ((p[1] > 0x14 && ((u8 FAR*)p)[0x25] != 1) || p[0] > 0xd2 || p[0] < 0) {
    pop_ax(); set_al(1); retf_leave();
    return rd_al();
  }
  pop_ax();
  f_1408_002a(p);
  retf_leave();
  return rd_al();
}

/* MANDATE RUN (2026-12-09, part 114): standard gates default 322/31/47,
   deep 331/29/40; audit-only --ptr-hi run fully clean (400/0/0).
   firstdiv spot traces (default trials 1, 17) show the split is the
   callee consuming this function's own return address off the stack
   (PROOF part 22 class; analysis/deviation/0079/run1/). Promoted
   under CHANGES.md deviation D13 into the FUNCTIONAL count only. */
