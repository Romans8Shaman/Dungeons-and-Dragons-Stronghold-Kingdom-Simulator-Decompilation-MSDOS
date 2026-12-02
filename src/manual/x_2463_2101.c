/* sks: ret=void near=0 */
/* r16z: reset the game state for a new game: g_8999 = 0xf8; f_2463_1697; g_9096 = 0;
   f_2463_20ee; many counters and flags cleared (g_90e3 = 5); g_0744 = 3*random(3) (0 with
   g_7144), g_8bb0 = 0x14 with g_7144 else random(0x14) (f_1337_005c); f_2463_08dc, f_1315_002a,
   f_2463_1fa9, f_1379_0020; view g_899f/g_899d = 0x48/0x1e; g_92cd[0..1] cleared (f_0000_2666);
   g_91e6 = 2 when g_909d >= 3; then the palette: p = f_1337_0020(g_90d0), f_13c2_002f(p, buf),
   f_12a6_011f(buf) unless g_7144; f_1356_004d(). Locals as the original's frame (buf -304, p -4). */
#include "ghidra.h"
#define B(a) (*(volatile u8 FAR*)MK_DG(a))
#define W(a) (*(volatile u16 FAR*)MK_DG(a))
extern volatile u8 __near g_8bb0;
extern char FAR g_92cd[];
extern void FAR * FAR g_90d0;
extern int FN f_2463_1697();
extern int FN f_2463_20ee();
extern u8 FN f_1337_005c();
extern int FN f_2463_08dc();
extern int FN f_1315_002a();
extern int FN f_2463_1fa9();
extern int FN f_1379_0020();
extern int FN f_0000_2666();
extern void FAR * FN f_1337_0020();
extern int FN f_13c2_002f();
extern int FN f_12a6_011f();
extern int FN f_1356_004d();
void FN x_2463_2101(void)
{
  volatile struct { char buf[0x300]; void FAR *p; } L;
  W(0x8999) = 0xf8;
  f_2463_1697();
  B(0x9096) = 0;
  f_2463_20ee();
  B(0x90e6) = 0;
  B(0x90e5) = 0;
  B(0x90e3) = 5;
  B(0x90e4) = 0;
  W(0x91df) = 0;
  B(0x906f) = 0;
  B(0x906e) = 0;
  B(0x906d) = 0;
  W(0x906b) = 0;
  W(0x9069) = 0;
  B(0x9210) = 0;
  B(0x0744) = (u8)(f_1337_005c(3) * 3);
  if (B(0x7144) != 0) {
    B(0x0744) = 0;
    g_8bb0 = 0x14;
  } else g_8bb0 = f_1337_005c(0x14);
  f_2463_08dc();
  f_1315_002a();
  f_2463_1fa9();
  f_1379_0020();
  W(0x899f) = 0x48;
  W(0x899d) = 0x1e;
  B(0x4756) = 1;
  W(0x4a14) = 0;
  W(0x4a12) = 0;
  W(0x9067) = 0;
  f_0000_2666((char FAR*)g_92cd, 0, 2);
  B(0x92cc) = 0;
  W(0x6a86) = 0;
  B(0x6a88) = 0;
  W(0x92ca) = 0;
  W(0x8993) = 0;
  W(0x8991) = 0;
  B(0x8990) = 0;
  B(0x693a) = 0;
  W(0x92c8) = 0;
  if (B(0x909d) >= 3) B(0x91e6) = 2;
  W(0x91e4) = 0;
  B(0x92c6) = 0;
  B(0x91e2) = 0;
  L.p = f_1337_0020(g_90d0);
  f_13c2_002f(L.p, (char FAR*)L.buf);
  if (B(0x7144) == 0) f_12a6_011f((char FAR*)L.buf);
  f_1356_004d();
}
