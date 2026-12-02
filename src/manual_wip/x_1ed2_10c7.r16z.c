/* sks: ret=void near=0 */
/* r16z: set the 3D-view handle of slot g_8980 to (x, y): clamp x to 0..0x38 and y to
   0..0x1c; outside the triangle (x > 0x1c with x-0x1c > y, or x < 0x1c with 0x1c-x > y) take the
   slot's previous values (signed bytes g_9078[slot], g_907d[slot]) instead; store them back; draw
   the three triangle edges (f_12a6_00a2, colours g_89a1..3), three lines (f_12a6_0101, colours
   g_89a4..6) and the handle point (f_12a6_00f2, colour 0x6c) to screen g_0430 with the handle
   at (x+0xf3, y+0x3b), then f_1ed2_0efd(slot). */
#include "ghidra.h"
extern volatile u8 __near g_8980;
extern volatile s8 FAR g_9078[];
extern volatile s8 FAR g_907d[];
extern volatile u16 FAR g_0430;
extern volatile u8 FAR g_89a1, FAR g_89a2, FAR g_89a3, FAR g_89a4, FAR g_89a5, FAR g_89a6;
extern int FN f_12a6_00a2();
extern int FN f_12a6_0101();
extern int FN f_12a6_00f2();
extern int FN f_1ed2_0efd();
void FN x_1ed2_10c7(volatile int x, volatile int y)
{
  if (x < 0) x = 0;
  if (y < 0) y = 0;
  if (x > 0x38) x = 0x38;
  if (y > 0x1c) y = 0x1c;
  if (x > 0x1c) {
    if (x - 0x1c > y) { x = g_9078[g_8980]; y = g_907d[g_8980]; }
  } else if (x < 0x1c) {
    if (0x1c - x > y) { x = g_9078[g_8980]; y = g_907d[g_8980]; }
  }
  g_9078[g_8980] = (s8)x;
  g_907d[g_8980] = (s8)y;
  f_12a6_00a2(0x10f, 0x3b, x + 0xf3, y + 0x3b, 0xf3, 0x57, (u16)g_89a1, g_0430);
  f_12a6_00a2(0x10f, 0x3b, x + 0xf3, y + 0x3b, 0x12b, 0x57, (u16)g_89a2, g_0430);
  f_12a6_00a2(x + 0xf3, y + 0x3b, 0xf3, 0x57, 0x12b, 0x57, (u16)g_89a3, g_0430);
  f_12a6_0101(0x10f, 0x3b, x + 0xf3, y + 0x3b, (u16)g_89a4, g_0430);
  f_12a6_0101(x + 0xf3, y + 0x3b, 0x12b, 0x57, (u16)g_89a5, g_0430);
  f_12a6_0101(x + 0xf3, y + 0x3b, 0xf3, 0x57, (u16)g_89a6, g_0430);
  f_12a6_00f2(x + 0xf3, y + 0x3b, x + 0xf3, y + 0x3b, 0x6c, g_0430);
  f_1ed2_0efd((u16)g_8980);
}
/* PARKED r16z: deep 0 DIFF; default 1 DIFF (also at --budget 300000): x=0,y=0x1c gives a zero-length
   line, f_12a6_0101(0xf3,0x57,0xf3,0x57,...) runs out of budget on the original side but returns on
   the C side with identical args, i.e. the callee depends on something outside its args (stack
   garbage?). Next: trialtrace that trial. */
