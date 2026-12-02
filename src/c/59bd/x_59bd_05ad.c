/* sks: ret=void near=0 */
#include "ghidra.h"
extern u8 FAR g_0438;
extern char FAR s_0726[];

/* blit two 105x10 strips from the 0726 buffers to VGA memory, adding colour base 0x40 */
void FN x_59bd_05ad(void)
{
  int y, x;
  if (g_0438 == 0) return;
  for (y = 0; y < 10; y++)
    for (x = 0; x < 0x69; x++)
      *(u8 FAR*)MK_FP(0xa000, (u16)(y * 0x140 + x - 0x1280)) = s_0726[(u16)(y * 0x69 + x + 0x8fa)] + 0x40;
  for (y = 0; y < 10; y++)
    for (x = 0; x < 0x69; x++)
      *(u8 FAR*)MK_FP(0xa000, (u16)(y * 0x140 + 0xed80 + x + 0x73)) = s_0726[(u16)(y * 0x69 + x + 0x4e0)] + 0x40;
}
