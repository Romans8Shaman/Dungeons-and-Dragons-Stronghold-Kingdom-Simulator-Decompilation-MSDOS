/* sks: ret=ax near=0 */
/* r16: first record (0x37 bytes, far g_908e) of side `side` without flag 2 (byte 0x33)
   that starts at cell (b, yb) or does not end at cell (a, ya); -1 if none. Map keys go through
   f_1379_0043. Like the original, the converted key a is stored back into its argument slot. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern int FN f_1379_0043();
int FN x_4a95_0000(char side, int b, int yb, volatile int a, int ya)
{
  uint i;
  a = f_1379_0043(a);
  b = f_1379_0043(b);
  for (i = 0; i < g_9097; i++) {
    if ((char)g_908e[i * 0x37 + 0x1a] != side) continue;
    if (g_908e[i * 0x37 + 0x33] & 2) continue;
    if (f_1379_0043(*(int FAR*)(g_908e + i * 0x37)) == b && *(int FAR*)(g_908e + i * 0x37 + 2) == yb)
      return i;
    if (f_1379_0043(*(int FAR*)(g_908e + i * 0x37 + 8)) != a || *(int FAR*)(g_908e + i * 0x37 + 0xa) != ya)
      return i;
  }
  return -1;
}
