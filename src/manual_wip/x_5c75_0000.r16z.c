/* sks: ret=al near=0 */
/* r16z: wait up to `limit` timer ticks for a key or click. Saves the timer dword *g_015b,
   sets DGROUP byte 0x78e1. Loop: when a key is waiting (f_12a6_0061), read it (f_12bb_007a):
   Esc (0x11b) -> 2, Enter (0x1c0d) -> 1. When f_12de_003e reports input or DGROUP byte 0x8baf is
   set: 2 if 0x8baf else 1. Then elapsed = f_1315_0034(start); elapsed >= limit -> 0.
   Register mirror: the key in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR * __near g_015b;
extern volatile u8 __near g_78e1, g_8baf;
extern u8 FN f_12a6_0061();
extern u16 FN f_12bb_007a();
extern int FN f_12de_003e();
extern u32 FN f_1315_0034();
u8 FN x_5c75_0000(volatile u32 limit)
{
  volatile struct { u16 lo, hi; } L;
  rm_save_si();
  { volatile u16 FAR *t = g_015b; L.hi = t[1]; L.lo = t[0]; }
  g_78e1 = 1;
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
/* PARKED r16z (21:04 ET): failed the first deep run (round rule: park on the first deep failure). See PROGRESS part 41. */
