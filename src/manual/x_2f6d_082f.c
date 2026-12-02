/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern volatile u32 FAR * FAR g_015b;
/* ticks elapsed since t0, allowing for the midnight wrap (0x1800b0 ticks per day) */
u32 FN x_2f6d_082f(u32 t0)
{
  u32 now = *g_015b;
  if (t0 > now) return now + 0x1800b0UL - t0;
  return now - t0;
}
