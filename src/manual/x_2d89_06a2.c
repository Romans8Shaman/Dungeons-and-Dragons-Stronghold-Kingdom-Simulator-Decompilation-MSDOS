/* sks: ret=void near=0 */
/* r13: hand-fixed. Draws a 3-line marker on the mini-map for every visible unit.
   Units are a FAR pointer table in segment s_117a; g_8a09 is a FAR map grid. The r7 g2c C read
   both through the wrong segments (difftest coverage 16%; found by the DOSBox demo bisect). */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FAR g_0438;
extern u16 FAR * FAR g_8a09;
extern int FAR g_900a;
extern int FAR g_900c;
extern u8 FAR g_90e6;
extern char FAR g_045e[];
extern int FN f_12a6_009d();
extern int FN f_1356_0034();

void FN x_2d89_06a2(void)
{
  u8 sel, i;
  int x, y, sx, sy;
  u8 FAR *u;
  sel = (u8)f_1356_0034();
  for (i = 0; i < g_90e6; i++) {
    u = ((u8 FAR* FAR*)s_117a)[i];
    if (u[0x3d] == 0) continue;
    x = *(int FAR*)(u + 0x39);
    y = *(int FAR*)(u + 0x3b);
    if (u[0x3f] != 0 && g_0438 == 0 &&
        (*(u16 FAR*)((u8 FAR*)g_8a09 + y * 0x128 + x * 2) & 8) == 0) continue;
    if (x < g_900c || g_900c + 0x22 < x) continue;
    if (y + 1 < g_900a || g_900a + 0xf < y) continue;
    sy = (y - g_900a) * 3 + 9;
    sx = (x - g_900c) * 2 + 0xed;
    if (sel == i) {
      f_12a6_009d(sx - 2, sx + 5, sy, 0x75, (char FAR*)g_045e);
      f_12a6_009d(sx - 2, sx + 5, sy + 1, 0x75, (char FAR*)g_045e);
      f_12a6_009d(sx - 2, sx + 5, sy + 2, 0x75, (char FAR*)g_045e);
    } else {
      f_12a6_009d(sx, sx + 3, sy, 0x75, (char FAR*)g_045e);
      f_12a6_009d(sx, sx + 3, sy + 1, 0x75, (char FAR*)g_045e);
      f_12a6_009d(sx, sx + 3, sy + 2, 0x75, (char FAR*)g_045e);
    }
  }
}
