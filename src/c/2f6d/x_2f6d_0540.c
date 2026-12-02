/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u16 FAR g_9014;
extern u16 FN f_2f6d_0451();

u16 FN x_2f6d_0540(int a, u8 b)
{
  g_9014 = f_2f6d_0451(b);
  return (u16)(((s32)(u16)(g_9014 + 1) * (s32)a) / 0x51L);
}
