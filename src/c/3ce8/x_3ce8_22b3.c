/* sks: ret=void near=0 args=--budget 5000000 */
/* r16z: count the records (0x37 bytes, far g_908e; g_9097 of them) with level byte +0x0f in
   [lo, hi] and owner byte +0x1a == owner (owner 0xff: instead those whose type +0x0d has a zero
   flag in s_095d:(type*0x95 + 0x26d6)); *n counts them, *sum adds their byte +0x0e. The auto C read
   the type table through g_908e's segment. Each record field is re-read after *n++, as in the
   original (they may alias). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern char FAR s_095d[];
void FN x_3ce8_22b3(u8 owner, u8 lo, u8 hi, int FAR *n, int FAR *sum)
{
  uint i;
  *n = 0;
  *sum = 0;
  for (i = 0; i < g_9097; i++) {
    if (owner == 0xff) {
      if (s_095d[(u16)((u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26d6)] != 0) continue;
    } else {
      if (g_908e[i * 0x37 + 0x1a] != owner) continue;
    }
    if (g_908e[i * 0x37 + 0xf] < lo) continue;
    if (g_908e[i * 0x37 + 0xf] > hi) continue;
    ++*n;
    *sum += g_908e[i * 0x37 + 0xe];
  }
}
