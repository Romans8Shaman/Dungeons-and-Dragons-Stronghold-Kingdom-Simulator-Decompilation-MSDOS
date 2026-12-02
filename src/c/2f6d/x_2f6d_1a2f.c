/* sks: ret=al near=0 */
/* r16: nearest record (0x37 bytes, far g_908e) of side `side` to cell (key, y), distance
   |dx| + 2|dy| (> 0), whose end cell (+8, +0xa) is not (key, y) and that matches `mode`:
   0 = not flag 2; 1 = no end cell and not flag 2; 2 = flag 1; 3 = flag 4 (flags in byte 0x33).
   Its index goes to *out; AL = 1 if found. (The r7 C wrote *out through a near pointer.) */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern int FN f_1379_0043();
#define R(o) (g_908e + i * 0x37 + (o))
u8 FN x_2f6d_1a2f(uint FAR *out, int mode, char side, volatile int key, int y)
{
  uint i, d, best = 0xffff;
  int a, b;
  key = f_1379_0043(key);
  for (i = 0; i < g_9097; i++) {
    if ((char)*R(0x1a) != side) continue;
    a = f_1379_0043(*(int FAR*)R(0)) - key;
    if (a < 0) a = -a;
    b = *(int FAR*)R(2) - y;
    if (b < 0) b = -b;
    d = a + b * 2;
    if (d == 0 || d >= best) continue;
    if (f_1379_0043(*(int FAR*)R(8)) == key && *(int FAR*)R(0xa) == y) continue;
    if ((mode == 0 && !(*R(0x33) & 2))
        || (mode == 1 && *(int FAR*)R(8) == 0 && *(int FAR*)R(0xa) == 0 && !(*R(0x33) & 2))
        || (mode == 2 && (*R(0x33) & 1))
        || (mode == 3 && (*R(0x33) & 4))) {
      *out = i;
      best = d;
    }
  }
  return best != 0xffff;
}
