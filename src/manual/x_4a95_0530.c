/* sks: ret=void near=0 args= */
/* r16z: make sure at least `want` records (0x37 bytes, far g_908e) of side `side` hold the
   order (key, y) at words 8 / 0xa (key compared through f_1379_0043): count those that already
   do, then take the nearest free ones via x_4a95_028d (first with mode 2, then 1, then 0),
   clearing byte 0x30 and setting words 8 / 0xa, until `want` is reached or none is left. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern int FN f_1379_0043();
extern u8 FN f_4a95_028d(uint FAR *out, int any, int side, int key, int y);
void FN x_4a95_0530(char side, u8 want, int key, int y)
{
  uint i;
  int n, k;
  if (want == 0) return;
  n = 0;
  for (i = 0; i < g_9097; i++) {
    if ((char)g_908e[i * 0x37 + 0x1a] != side) continue;
    k = f_1379_0043(*(int FAR*)(g_908e + i * 0x37 + 8));
    if (k == f_1379_0043(key) && *(int FAR*)(g_908e + i * 0x37 + 0xa) == y) n++;
  }
  for (k = 2; k >= 0; k--)
    while ((int)want > n && f_4a95_028d((uint FAR*)&i, k, (u8)side, key, y)) {
      g_908e[i * 0x37 + 0x30] = 0;
      *(int FAR*)(g_908e + i * 0x37 + 8) = key;
      *(int FAR*)(g_908e + i * 0x37 + 0xa) = y;
      n++;
    }
}
