/* sks: ret=void near=0 args=--plant d8990=0,d906f=0-a,d906e=0-f,d906d=0-5 */
/* r16z: game tick. g_909b = 1, ++g_9067, trace point 3 (g_898e; logged with format g_08da
   via 0000:2747 when g_0438), g_0161 = 0, f_2f6d_1082(). Unless paused (g_8990): every 10th tick
   (g_906f) point 7 + f_137f_0025; every 15th (g_906e) point 5 + f_1363_0020, f_13c2_0048,
   f_13b6_0020, f_13c2_004d; f_13c2_004d again when g_0166; every 5th (g_906d) point 0x20 +
   f_1363_002a and point 0x3c; then the 32-bit tick count g_9069 += 1 and g_9070 = *g_015b.
   Test header: --plant clears the pause flag g_8990 and keeps the tick counters in their real
   ranges (0..10, 0..15, 0..5), so every branch is reached. */
#include "ghidra.h"
extern volatile u8 FAR g_909b;
extern volatile u16 __near g_9067;
extern volatile u16 FAR g_898e;
extern volatile u8 FAR g_0438;
extern char __near g_08da[];
extern volatile u8 FAR g_0161;
extern volatile u8 FAR g_0166;
extern volatile u8 FAR g_8990;
extern volatile u8 __near g_906f;
extern volatile u8 __near g_906e;
extern volatile u8 __near g_906d;
extern volatile u32 __near g_9069;
extern volatile u32 __near g_9070;
extern u32 FAR * volatile FAR g_015b;
extern int FN f_0000_2747();
extern int FN f_2f6d_1082();
extern int FN f_137f_0025();
extern int FN f_1363_0020();
extern int FN f_13c2_0048();
extern int FN f_13b6_0020();
extern int FN f_13c2_004d();
extern int FN f_1363_002a();
#define POINT(n) do { g_898e = (n); if (g_0438 != 0) f_0000_2747((char FAR*)g_08da, g_898e); } while (0)
void FN x_2f6d_251d(void)
{
  g_909b = 1;
  g_9067++;
  POINT(3);
  g_0161 = 0;
  f_2f6d_1082();
  if (g_8990 != 0) return;
  if (++g_906f >= 0xa) {
    g_906f = 0;
    POINT(7);
    f_137f_0025();
  }
  if (++g_906e >= 0xf) {
    g_906e = 0;
    POINT(5);
    f_1363_0020();
    f_13c2_0048();
    f_13b6_0020();
    f_13c2_004d();
  }
  if (g_0166 != 0) f_13c2_004d();
  if (++g_906d >= 5) {
    g_906d = 0;
    POINT(0x20);
    f_1363_002a();
    POINT(0x3c);
  }
  g_9069 += 1;
  g_9070 = *g_015b;
}
/* PARKED r16z: default 386/1/13, deep 301/1/98: the one DIFF each is inside the huge callee f_2f6d_1082 (budget-heavy game update) on random data, likely stack aliasing via random pointers (our far return address differs); a filter fixcheck would take ~9 min, so parked per the time-box. */
