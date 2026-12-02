/* sks: ret=void near=0 args= */
/* r16z: for each of n 30-byte entries in q, take list k = q[i*0x1e] of base (far list heads
   at base + 0x58 + k*4) and pass every node to f_134c_0025 after cutting its far next link (+1);
   the result for the first node becomes the new list head. */
#include "ghidra.h"
extern void FAR * FN f_134c_0025();
void FN x_3247_1cae(u8 FAR *base, u8 FAR *q, int n)
{
  int i;
  for (i = 0; i < n; i++) {
    u16 k = q[i * 0x1e];
    u8 FAR *p, FAR *nx;
    char first;
    if (*(void FAR * FAR*)(base + k * 4 + 0x58) == 0) continue;
    p = *(u8 FAR * FAR*)(base + k * 4 + 0x58);
    first = 1;
    while (p != 0) {
      nx = *(u8 FAR * FAR*)(p + 1);
      *(void FAR * FAR*)(p + 1) = 0;
      if (first) *(void FAR * FAR*)(base + k * 4 + 0x58) = f_134c_0025(p);
      else f_134c_0025(p);
      first = 0;
      p = nx;
    }
  }
}
