/* sks: ret=void near=0 args=--plant d9097=0-21c --budget 20000000 */
/* r16z: mark paired records. Clear byte +0x18 of all g_9097 records (0x37 bytes, far
   g_908e); then for each unmarked record a, find the first record b with the same y word (+2),
   a different type flag s_095d:(type*0x95 + 0x26d6) and the same f_488d_0000(word +0) group as a;
   mark both (+0x18 = 1). The auto C called a wrong segment and read the type table through
   g_908e's segment. Test: record count planted at random 0..0x21c (540, the game's limit: 403f
   compares g_9097 with 0x21c); the double loop then needs up to ~15M instructions (budget 20M both sides). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern char FAR s_095d[];
extern int FN f_488d_0000();
void FN x_488d_000e(void)
{
  uint a, b;
  char fl;
  int grp, y;
  for (a = 0; a < g_9097; a++) g_908e[a * 0x37 + 0x18] = 0;
  for (a = 0; a < g_9097; a++) {
    if (g_908e[a * 0x37 + 0x18] != 0) continue;
    fl = s_095d[(u16)((u16)g_908e[a * 0x37 + 0xd] * 0x95 + 0x26d6)];
    grp = f_488d_0000(*(int FAR*)(g_908e + a * 0x37));
    y = *(int FAR*)(g_908e + a * 0x37 + 2);
    for (b = 0; b < g_9097; b++) {
      if (*(int FAR*)(g_908e + b * 0x37 + 2) != y) continue;
      if (s_095d[(u16)((u16)g_908e[b * 0x37 + 0xd] * 0x95 + 0x26d6)] == fl) continue;
      if (f_488d_0000(*(int FAR*)(g_908e + b * 0x37)) != grp) continue;
      g_908e[a * 0x37 + 0x18] = 1;
      g_908e[b * 0x37 + 0x18] = 1;
      break;
    }
  }
}
