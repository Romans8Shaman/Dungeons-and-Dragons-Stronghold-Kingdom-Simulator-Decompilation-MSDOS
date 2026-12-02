/* sks: ret=void near=0 */
/* r16q: mini-map markers for active units (s_117a far pointer table, byte 0x3d set):
   unit at map cell (x=+0x39, y=+0x3b); hidden units (+0x3f) are drawn only when g_0438 is set or
   the far map grid g_8a09 (stride 0x128) has bit 8 at the cell. Draws 3 one-pixel lines; the
   current unit (f_1356_0034) gets a wider marker. Hand-read rewrite: the r7 C read the unit table
   and the grid through DGROUP, compared the view bounds unsigned where the original uses jge,
   and sign-extended the unit count g_90e6. */
#include "ghidra.h"
extern char FAR s_117a[];
extern volatile u8 FAR g_0438;
extern volatile u8 FAR g_0862;
extern u16 FAR * volatile FAR g_8a09;
extern volatile int FAR g_900e;
extern volatile int FAR g_9010;
extern volatile u8 FAR g_90e6;
extern int FN f_12a6_009d();
extern u8 FN f_1356_0034();
#define UNIT(i) (((u8 FAR* FAR*)s_117a)[i])
void FN x_2d89_135d(void)
{
  u8 cur, i;
  int x, y, si, di;
  if (g_0862 != 0xff) return;
  cur = f_1356_0034();
  for (i = 0; i < g_90e6; i++) {
    if (UNIT(i)[0x3d] == 0) continue;
    x = *(int FAR*)(UNIT(i) + 0x39);
    y = *(int FAR*)(UNIT(i) + 0x3b);
    if (UNIT(i)[0x3f] != 0 && g_0438 == 0 &&
        (*(u16 FAR*)((u8 FAR*)g_8a09 + (u16)(y * 0x128) + (u16)(x * 2)) & 8) == 0) continue;
    if (x < g_9010) continue;
    if ((u16)(g_9010 + 0x69) < (u16)x) continue;
    if (y < g_900e) continue;
    if ((u16)(g_900e + 0x2f) < (u16)y) continue;
    di = (y - g_900e) * 3 + 9;
    si = (x - g_9010) * 2 + 10;
    if (cur == i) {
      f_12a6_009d(si - 2, si + 5, di, 0x75, 0x440, DGSEG);
      f_12a6_009d(si - 2, si + 5, di + 1, 0x75, 0x440, DGSEG);
      f_12a6_009d(si - 2, si + 5, di + 2, 0x75, 0x440, DGSEG);
    } else {
      f_12a6_009d(si, si + 3, di, 0x75, 0x440, DGSEG);
      f_12a6_009d(si, si + 3, di + 1, 0x75, 0x440, DGSEG);
      f_12a6_009d(si, si + 3, di + 2, 0x75, 0x440, DGSEG);
    }
  }
}
