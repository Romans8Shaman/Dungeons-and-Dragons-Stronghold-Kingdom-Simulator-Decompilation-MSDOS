/* sks: ret=void near=0 args=--plant d8970=0-4ff,d90de=ffff|ff|ff00,d90e0=ffff|ff|ff00,d90e2=ffff|ff|0 */
/* r16z: f_12bb_0025(); g_8980 = g_8971, g_896f = g_8970; f_59bd_11d2(0); clamp g_8980 to
   5, then step it down (wrapping 0 -> 5) while it is not 5 and slot g_90de[g_8980] is 0xff;
   Test header: --plant g_8971 = 0..4 and slots g_90de[0..5] mostly 0xff, so the step-down loop
   runs (COVDUMP check r16z). DGROUP bytes read DS-relative so BX at f_59bd_11d2 is as the original;
   f_12bb_005c() if g_7144 == 0; f_12bb_0061(); g_9070/g_9072 = the far pointer at *g_015b. */
#include "ghidra.h"
extern u16 FAR * FAR g_015b;
extern volatile u8 FAR g_7144;
extern volatile u8 __near g_896f;
extern volatile u8 __near g_8970;
extern volatile u8 __near g_8971;
extern volatile u8 __near g_8980;
extern volatile u16 FAR g_9070;
extern volatile u16 FAR g_9072;
extern volatile u8 FAR g_90de[];
extern int FN f_12bb_0025();
extern int FN f_12bb_005c();
extern int FN f_12bb_0061();
extern int FN f_59bd_11d2();
void FN x_59bd_18c6(void)
{
  f_12bb_0025();
  g_8980 = g_8971;
  g_896f = g_8970;
  f_59bd_11d2(0);
  if (g_8980 > 5) g_8980 = 5;
  while (g_8980 != 5 && g_90de[g_8980] == 0xff) {
    if (g_8980 == 0) g_8980 = 5;
    else g_8980--;
  }
  if (g_7144 == 0) f_12bb_005c();
  f_12bb_0061();
  g_9072 = g_015b[1];
  g_9070 = g_015b[0];
}
