/* sks: ret=void near=0 */
/* r16z: open the map screen. DGROUP 0x9016 = 0xff, 0x26a8 = 1; load v = f_1337_0020(g_9284);
   unpack its palette into a local 0x300-byte buffer (f_13c2_002f(v, pal)); clear the rectangle
   (0xc, 7)-(0xde, 0x96) colour 0xec on screen 0xa000 (f_12a6_00f2); set the palette (f_12a6_011f);
   then draw the images g_8b85, g_92a4 and g_92a0 at (0, 0) with mask 0x1410:0x44a, mode 0x10
   (f_12d3_0034). */
#include "ghidra.h"
extern volatile u8 __near g_9016, g_26a8;
extern void FAR * __near g_9284;
extern void FAR * __near g_8b85;
extern void FAR * __near g_92a4;
extern void FAR * __near g_92a0;
extern u32 FN f_1337_0020();
extern int FN f_13c2_002f();
extern int FN f_12a6_00f2();
extern int FN f_12a6_011f();
extern int FN f_12d3_0034();
#define MASK ((void FAR*)MK_FP(DGSEG, 0x44a))
void FN x_3ce8_0081(void)
{
  volatile struct { u8 pal[0x300]; u32 v; } L;
  g_9016 = 0xff;
  g_26a8 = 1;
  L.v = f_1337_0020(g_9284);
  f_13c2_002f(L.v, (u8 FAR*)L.pal);
  f_12a6_00f2(0xc, 7, 0xde, 0x96, 0xec, 0xa000);
  f_12a6_011f((u8 FAR*)L.pal);
  f_12d3_0034(g_8b85, 0, 0, MASK, 0x10, 0);
  f_12d3_0034(g_92a4, 0, 0, MASK, 0x10, 0);
  f_12d3_0034(g_92a0, 0, 0, MASK, 0x10, 0);
}
