/* sks: ret=ax near=0 */
/* r16: index of the 0x12-byte entry (s_11f2, g_91df entries) on row y whose span
   [x0, x0 + len - 1] (word 2, byte 7) covers x; -1 if none. */
#include "ghidra.h"
extern char FAR s_11f2[];
extern uint FAR g_91df;
int FN x_456d_2937(int x, int y)
{
  uint i;
  int x0;
  for (i = 0; i < g_91df; i++) {
    if (*(int FAR*)(s_11f2 + i * 0x12 + 4) != y) continue;
    x0 = *(int FAR*)(s_11f2 + i * 0x12 + 2);
    if (x0 + (int)*(u8 FAR*)(s_11f2 + i * 0x12 + 7) - 1 >= x && x0 <= x) return i;
  }
  return -1;
}
