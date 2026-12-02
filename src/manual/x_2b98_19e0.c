/* sks: ret=void near=0 */
/* r16z: (re)build the two side panels: free the old panel images g_07e3 / g_07e7
   (f_1337_0070), g_898e = 0x28 (progress), f_12f8_0039(g_7144 == 0), grab the panel areas
   (12, 7)-(0xde, 0x4d) and (12, 0x4e)-(0xde, 0x96) of page g_0448 with f_12d3_0020, g_898e = 0x29,
   f_1322_0098() if g_07eb, g_07eb = 0, g_8ff7 = g_0448, g_898e = 0x2a, f_1408_0039(), and
   g_8ff6 = 1 if f_2b98_0000() says so. */
#include "ghidra.h"
extern void FAR * volatile __near g_07e3;
extern void FAR * volatile __near g_07e7;
extern volatile u8 __near g_07eb;
extern volatile u16 __near g_8ff7;
extern volatile u8 __near g_8ff6;
extern volatile u16 FAR g_898e;
extern volatile u8 FAR g_7144;
extern volatile u16 FAR g_0448;
extern int FN f_1337_0070();
extern int FN f_12f8_0039();
extern void FAR * FN f_12d3_0020();
extern int FN f_1322_0098();
extern int FN f_1408_0039();
extern u8 FN f_2b98_0000();
void FN x_2b98_19e0(void)
{
  if (g_07e3 != 0) f_1337_0070(g_07e3);
  if (g_07e7 != 0) f_1337_0070(g_07e7);
  g_898e = 0x28;
  if (g_7144 == 0) f_12f8_0039(1);
  else f_12f8_0039(0);
  g_07e3 = f_12d3_0020(0, g_0448, 0xc, 7, 0xde, 0x4d);
  g_07e7 = f_12d3_0020(0, g_0448, 0xc, 0x4e, 0xde, 0x96);
  g_898e = 0x29;
  if (g_07eb) f_1322_0098();
  g_07eb = 0;
  g_8ff7 = g_0448;
  g_898e = 0x2a;
  f_1408_0039();
  if (f_2b98_0000()) g_8ff6 = 1;
}
