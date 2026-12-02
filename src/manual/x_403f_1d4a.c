/* sks: ret=dxax near=0 */
/* r16t: scale a long by (100 + pct) / 100, unsigned (LXMUL then LUDIV); pct is
   zero-extended (the original clears CX), which the g2c C got wrong (sign extension).
   pct = 0 returns the value unchanged. */
#include "ghidra.h"
u32 FN x_403f_1d4a(u16 lo, u16 hi, u16 pct)
{
  u32 v = ((u32)hi << 16) | lo;
  if (pct == 0) return v;
  return (v * (u32)(u16)(pct + 100)) / 100UL;
}
