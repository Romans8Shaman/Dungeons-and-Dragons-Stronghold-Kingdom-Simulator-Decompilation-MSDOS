/* sks: ret=al near=0 args=--plant de4=0-30,de6=0-c7,de8=0-1,r2=1-c,r3=0-8 */
/* r16z: menu click hit test. Mouse (g_00e4 x, g_00e6 y, g_00e8 buttons): released over the
   scroll box (x 9..0x18, y >= 0xb5) -> 0. Released over the list (x 0x16..0x25, y from 0x1a to
   n*15 + 0x19): line r = (y - 0x1a) / 15, if y is on its 15-pixel row (not the gap) and entry
   tbl[r + base] is set, redraw it (f_354f_02fb(tbl, r, base)) and return g_8980 = r + 1.
   Otherwise 0xff.
   Test header: --plant puts the mouse on real screen positions near the list (x 0..0x30, y 0..0xc7,
   buttons 0/1) with n 1..12 lines and base 0..8, so the hit branches are reached. */
#include "ghidra.h"
extern volatile u16 FAR g_00e4;
extern volatile u16 FAR g_00e6;
extern volatile u16 FAR g_00e8;
extern volatile u8 FAR g_8980;
extern int FN f_354f_02fb();
u8 FN x_354f_0404(void FAR * FAR *tbl, int n, int base)
{
  volatile u16 r;
  if (g_00e8 == 0 && g_00e4 >= 9 && g_00e4 <= 0x18 && g_00e6 >= 0xb5) return 0;
  if (g_00e8 == 0 && g_00e4 >= 0x16 && g_00e4 <= 0x25 && g_00e6 >= 0x1a
      && (u16)(n * 15 - 15 + 0x28) >= g_00e6) {
    r = (g_00e6 - 0x1a) / 15;
    if ((u16)(g_00e6 - (r * 15 + 0x1a)) <= 0xe && tbl[r + base] != 0) {
      f_354f_02fb(tbl, r, base);
      g_8980 = (u8)r + 1;
      return g_8980;
    }
  }
  return 0xff;
}
