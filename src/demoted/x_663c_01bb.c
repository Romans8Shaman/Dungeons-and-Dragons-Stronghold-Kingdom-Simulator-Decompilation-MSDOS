/* sks: ret=ax near=0 args=--budget 2000000 */
/* r16p: among records (0x37 bytes, far g_908e) at cell (key, y) whose type (byte 0x0d) has
   a zero flag in s_095d:26d6 and whose owner byte 0x1a is > `min`, find the smallest owner; its
   index goes to *out. Returns that owner, or 0xffff if none. The r7 C read byte 0x0d through DS and
   the table through g_908e's segment (found by hand-reading). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern char FAR s_095d[];
extern int FN f_1379_0043();
uint FN x_663c_01bb(int min, int key, int y, uint FAR *out)
{
  uint i;
  u8 best = 0xff;
  for (i = 0; i < g_9097; i++) {
    if (f_1379_0043(*(int FAR*)(g_908e + i * 0x37)) != key) continue;
    if (*(int FAR*)(g_908e + i * 0x37 + 2) != y) continue;
    if (s_095d[(u16)((u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26d6)] != 0) continue;
    if ((int)g_908e[i * 0x37 + 0x1a] <= min) continue;
    if (g_908e[i * 0x37 + 0x1a] >= best) continue;
    best = g_908e[i * 0x37 + 0x1a];
    *out = i;
  }
  return best == 0xff ? 0xffff : best;
}
