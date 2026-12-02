/* sks: ret=al near=0 */
/* r16: nearest record (0x37 bytes, far g_908e) of side `side` to cell (key, y), distance
   |dx| + 2|dy| (> 0), skipping flag 2 (byte 0x33) and, unless `any`, flag 8. Its index goes to
   *out. AL = 1 if one was found. (The r7 C wrote *out through a near pointer.) */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern int FN f_1379_0043();
u8 FN x_4a95_028d(uint FAR *out, char any, char side, volatile int key, int y)
{
  uint i, d, best = 0xffff;
  int a, b;
  key = f_1379_0043(key);
  for (i = 0; i < g_9097; i++) {
    if ((char)g_908e[i * 0x37 + 0x1a] != side) continue;
    a = f_1379_0043(*(int FAR*)(g_908e + i * 0x37)) - key;
    if (a < 0) a = -a;
    b = *(int FAR*)(g_908e + i * 0x37 + 2) - y;
    if (b < 0) b = -b;
    d = a + b * 2;
    if (d == 0 || d >= best) continue;
    if (g_908e[i * 0x37 + 0x33] & 2) continue;
    if (!any && (g_908e[i * 0x37 + 0x33] & 8)) continue;
    best = d;
    *out = i;
  }
  return best != 0xffff;
}
