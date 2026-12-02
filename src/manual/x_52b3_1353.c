/* sks: ret=void near=0 args=--budget 2000000 */
/* r16: clears flag 0x04 (byte 0x33) in every 0x37-byte record owned by side (byte 0x1a). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
void FN x_52b3_1353(u8 side)
{
  uint i;
  for (i = 0; i < g_9097; i++)
    if (g_908e[i * 0x37 + 0x1a] == side) g_908e[i * 0x37 + 0x33] &= 0xfb;
}
