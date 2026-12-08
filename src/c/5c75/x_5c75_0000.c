/* sks: ret=al near=0 */
/* r16z draft, continued 2026-12-07: wait up to `limit` timer ticks for a key or
   click. Saves the timer dword *g_015b, sets DGROUP byte 0x78e1. Loop: when a key is waiting
   (f_12a6_0061), read it (f_12bb_007a): Esc (0x11b) -> 2, Enter (0x1c0d) -> 1. When f_12de_003e
   reports input or DGROUP byte 0x8baf is set: 2 if 0x8baf else 1. Then elapsed =
   f_1315_0034(start); elapsed >= limit -> 0. The key is mirrored in SI as in the original.
   Deep fix: at the first f_12a6_0061 call the original arrives with AX = DGROUP (its
   prologue reloads AX with the segment at 0x1e, after loading the timer), DX = timer lo,
   ES = DGROUP, BX = the timer pointer's offset. Watcom's C load left AX = timer lo, DX = 0,
   ES = its own scratch segment (firstdiv trial 5, deep). pin_first loads AX/BX/DX from
   memory operands and sets ES = AX immediately before the first call; later loop iterations
   reach the call with callee leftovers on both sides, as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR * __near g_015b;
extern volatile u8 __near g_78e1, g_8baf;
extern u8 FN f_12a6_0061();
extern u16 FN f_12bb_007a();
extern int FN f_12de_003e();
extern u32 FN f_1315_0034();
/* mov es, ax (AX/BX/DX already loaded by the parm convention) */
void pin_first(u16 axv, u16 bxv, u16 dxv);
#pragma aux pin_first = 0x8e 0xc0 parm [ax] [bx] [dx] modify exact [es];
u8 FN x_5c75_0000(volatile u32 limit)
{
  volatile struct { u16 lo, hi; } L;
  volatile u16 bxoff;
  rm_save_si();
  { volatile u16 FAR *t = g_015b; L.hi = t[1]; L.lo = t[0]; bxoff = (u16)(u32)t; }
  g_78e1 = 1;
  pin_first(DGSEG, bxoff, L.lo);
  for (;;) {
    if (f_12a6_0061()) {
      rm_set_si(f_12bb_007a());
      if (rm_get_si() == 0x11b) { rm_rest_si(); return 2; }
      if (rm_get_si() == 0x1c0d) { rm_rest_si(); return 1; }
    }
    if (f_12de_003e() != 0 || g_8baf != 0) { u8 r = g_8baf ? 2 : 1; rm_rest_si(); return r; }
    if (f_1315_0034(((u32)L.hi << 16) | L.lo) >= limit) { rm_rest_si(); return 0; }
  }
}
