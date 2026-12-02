/* sks: ret=al near=0 */
/* r16z: does unit u (record g_908e + u*0x37) pass the current filter? Unless the filter
   level g_4b6d is 0xfe, the unit's byte +0x0f must lie in g_4aee[lvl] .. g_4afa[lvl] (DGROUP
   tables), else 0. Then: if the filter side g_4b6e is 0xff, 1 when the type +0x0d has a zero
   byte at s_095d + type*0x95 + 0x26d6, else 0; otherwise 1 when the unit's +0x1a equals g_4b6e. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u8 FAR g_4b6d;
extern volatile u8 FAR g_4b6e;
extern volatile u8 FAR g_4aee[];
extern volatile u8 FAR g_4afa[];
extern volatile u8 FAR s_095d[];
#define U(o) (*(volatile u8 FAR*)(g_908e + u * 0x37 + (o)))
u8 FN x_2d89_1045(int u)
{
  volatile u16 w;
  if (g_4b6d != 0xfe) {
    if (g_4aee[g_4b6d] > U(0xf)) return 0;
    if (g_4afa[g_4b6d] < U(0xf)) return 0;
  }
  if (g_4b6e == 0xff) {
    w = U(0xd);
    return s_095d[(u16)(w * 0x95 + 0x26d6)] == 0 ? 1 : 0;
  }
  return U(0x1a) == g_4b6e ? 1 : 0;
}
