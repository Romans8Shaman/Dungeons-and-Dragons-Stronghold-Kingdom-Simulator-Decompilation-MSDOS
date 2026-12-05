/* sks: ret=void near=0 */
/* r16z: open the menu cursor box. g_896c = 0, g_897b = 0, g_015f = 1. Position: slot
   g_8980 == 0 -> (x, y) = (3, 0xb0), else (0x16, g_8980 * 15 + 0xb). Free the old save buffer
   g_0434 (f_1337_0070) if set; g_0434 = f_12d3_0020(0xa000:0, x, y, x + 0xd, y + 9) (save the
   screen area); f_12d3_002a(g_8b75, y * 320 + x, 0xa000) (draw). If !g_00e8:
   f_12f8_002f(0, 1, f_12bb_002a(x)). */
#include "ghidra.h"
extern volatile u8 FAR g_896c, g_897b, g_015f, g_8980;
extern volatile u16 FAR g_897c, g_897e, g_00e8;
extern void FAR * volatile FAR g_0434;
extern void FAR * volatile FAR g_8b75;
extern int FN f_1337_0070();
extern void FAR * FN f_12d3_0020();
extern int FN f_12d3_002a();
extern int FN f_12bb_002a();
extern int FN f_12f8_002f();
void FN x_354f_01b2(void)
{
  g_896c = 0;
  g_897b = 0;
  g_015f = 1;
  if (g_8980 == 0) { g_897e = 3; g_897c = 0xb0; }
  else { g_897e = 0x16; g_897c = (u16)g_8980 * 15 - 0xf + 0x1a; }
  if (g_0434 != 0) f_1337_0070(g_0434);
  g_0434 = f_12d3_0020((void FAR*)MK_FP(0xa000, 0), g_897e, g_897c, g_897e + 0xd, g_897c + 9);
  f_12d3_002a(g_8b75, g_897c * 0x140 + g_897e, 0xa000);
  if (g_00e8 == 0) f_12f8_002f(0, 1, f_12bb_002a(g_897e));
}
