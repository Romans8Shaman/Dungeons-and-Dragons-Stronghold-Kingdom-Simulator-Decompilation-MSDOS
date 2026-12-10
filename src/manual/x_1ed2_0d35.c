/* sks: ret=ax near=0 */
/* r16z: wait for a key or a click on the map view. Each new timer value (*g_015b) runs
   f_1ed2_0938; paused (g_8990) -> close (f_12de_0020(g_044a), f_1ed2_0ad1) and 0. A key
   (f_12a6_0061): close, read keys with f_1ed2_0adf until none are left, return the last one
   (trace points 0x3b / 0x35, format g_024c). A mouse event (f_12de_002f(&x, &y)) at a new
   position, or after the mouse was idle once: g_00e8 = 1 when it was not idle, close, g_00ea =
   screen pixel under the mouse (a000:y*320+x), trace point 0x36, return -1.
   r is volatile so the frame is as deep as the original (12 bytes below bp). */
#include "ghidra.h"
extern volatile u16 __near g_00e4;
extern volatile u16 __near g_00e6;
extern volatile u16 __near g_00e8;
extern volatile u8 __near g_00ea;
extern volatile u32 FAR * volatile __near g_015b;
extern volatile u8 FAR g_8990;
extern volatile u16 FAR g_898e;
extern volatile u8 FAR g_0438;
extern char FAR g_044a[];
extern char __near g_024c[];
extern int FN f_12de_0025();
extern int FN f_12de_0020();
extern int FN f_12de_002f();
extern u8 FN f_12a6_0061();
extern int FN f_1ed2_0938();
extern int FN f_1ed2_0ad1();
extern int FN f_1ed2_0adf();
extern int FN f_0000_2747();
#define POINT(n) do { g_898e = (n); if (g_0438 != 0) f_0000_2747((char FAR*)g_024c, g_898e); } while (0)
int FN x_1ed2_0d35(void)
{
  volatile u32 last;
  volatile u8 idle;
  volatile u16 y0;
  u16 x0;
  volatile int r;
  last = 0xffffffffUL;
  f_12de_0025((char FAR*)g_044a);
  idle = 0;
  x0 = g_00e4;
  y0 = g_00e6;
  g_00e8 = 0;
  for (;;) {
    if (*g_015b != last) {
      last = *g_015b;
      f_1ed2_0938();
      if (g_8990 != 0) {
        f_12de_0020((char FAR*)g_044a);
        f_1ed2_0ad1();
        return 0;
      }
    }
    if (f_12a6_0061() != 0) {
      POINT(0x3b);
      f_12de_0020((char FAR*)g_044a);
      f_1ed2_0ad1();
      do r = f_1ed2_0adf(); while (f_12a6_0061() != 0);
      POINT(0x35);
      return r;
    }
    if (f_12de_002f((u16 FAR*)&g_00e4, (u16 FAR*)&g_00e6) == 0) {
      idle = 1;
      continue;
    }
    if (idle == 0 && x0 == g_00e4 && y0 == g_00e6) continue;
    if (idle == 0) g_00e8 = 1;
    f_12de_0020((char FAR*)g_044a);
    g_00ea = *(u8 FAR*)MK_FP(0xa000, (u16)(g_00e6 * 0x140 + g_00e4));
    f_1ed2_0ad1();
    POINT(0x36);
    return -1;
  }
}
/* PARKED r16z: default 200/0/200 (cov 60); deep 203/10/187: callee writes through random pointers swap bytes between the stack and DGROUP (e.g. 0x24406 / 0x29b5d) and SI/DI come back different; frame depth already matched (volatile r). */
