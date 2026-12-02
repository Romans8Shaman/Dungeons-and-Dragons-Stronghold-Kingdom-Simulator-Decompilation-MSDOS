/* sks: ret=al near=0 */
/* r16z: is the 2x2 block at (x, y) flat enough to build on? 0 off the map (as
   x_2f6d_0000); else the four signed heights of the height layer g_8a05 (0x3c rows of 0x94 bytes)
   at (x, y), (x+1, y), (x, y+1), (x+1, y+1) must differ by less than 0x3c. Heights in a local
   array, as in the original. */
#include "ghidra.h"
extern char FAR * volatile FAR g_8a05;
u8 FN x_2f6d_00d8(int x, int y)
{
  volatile int h[4];
  int lo, hi, i;
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) return 0;
  h[0] = g_8a05[y * 0x94 + x];
  h[1] = g_8a05[y * 0x94 + x + 1];
  h[2] = g_8a05[y * 0x94 + x + 0x94];
  h[3] = g_8a05[y * 0x94 + x + 0x95];
  lo = hi = h[0];
  for (i = 1; i <= 3; i++) {
    if (h[i] < lo) lo = h[i];
    if (h[i] > hi) hi = h[i];
  }
  return hi - lo < 0x3c ? 1 : 0;
}
