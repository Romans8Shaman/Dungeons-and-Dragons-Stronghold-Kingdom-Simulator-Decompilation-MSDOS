/* sks: ret=void near=0 args=--plant r1=0,r2=0 */
/* r16z: leave a screen (mode m, picture p): for m other than 0 and 3, f_5c75_078f("<g_7165>",
   0) and f_12c4_004d(9, 0); for m != 2, f_13d0_002f(0) when p is null else f_13d0_002a(p);
   f_12de_0020(&g_044a); f_12e3_0043(); g_7144 = 0; f_12d3_0034(g_90a3, 0, 0, &g_044a, 0x10, 0);
   backgrounds g_909f at 0x9af and g_89f1 at 0xc51d (f_12d3_002a, segment a000); g_9016 = g_4756 =
   g_9096 = 0; f_12e3_0034(); g_07a6 = g_07a7 = 0xff; f_12f8_002a(); f_13d0_002f(1) if m != 0.
   Test header: --plant p = 0 (in about half the trials), so the null-picture path runs (COVDUMP
   check r16z). */
#include "ghidra.h"
extern volatile u8 FAR g_07a6;
extern volatile u8 FAR g_07a7;
extern char FAR g_044a[];
extern volatile u8 FAR g_4756;
extern volatile u8 __near g_7144;
extern char __near g_7165[];
extern volatile u8 FAR g_9016;
extern volatile u8 FAR g_9096;
extern void FAR * FAR g_909f;
extern void FAR * FAR g_90a3;
extern void FAR * FAR g_89f1;
extern int FN f_12c4_004d();
extern int FN f_12d3_002a();
extern int FN f_12d3_0034();
extern int FN f_12de_0020();
extern int FN f_12e3_0034();
extern int FN f_12e3_0043();
extern int FN f_12f8_002a();
extern int FN f_13d0_002a();
extern int FN f_13d0_002f();
extern int FN f_5c75_078f();
void FN x_5c75_0190(u8 m, void FAR *p)
{
  if (m != 0 && m != 3) {
    f_5c75_078f((char FAR*)g_7165, 0);
    f_12c4_004d(9, 0);
  }
  if (m != 2) {
    if (p == 0) f_13d0_002f(0);
    else f_13d0_002a(p);
  }
  f_12de_0020((char FAR*)g_044a);
  f_12e3_0043();
  g_7144 = 0;
  f_12d3_0034(g_90a3, 0, 0, (char FAR*)g_044a, 0x10, 0);
  f_12d3_002a(g_909f, 0x9af, 0xa000);
  f_12d3_002a(g_89f1, 0xc51d, 0xa000);
  g_9016 = 0;
  g_4756 = 0;
  g_9096 = 0;
  f_12e3_0034();
  g_07a6 = 0xff;
  g_07a7 = 0xff;
  f_12f8_002a();
  if (m != 0) f_13d0_002f(1);
}
