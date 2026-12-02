/* sks: ret=dxax near=0 */
/* r16s: true when slot i (0..0xd2) of the word table at s_06b3:0000 is zero.
   Out of range: AL=0 and AH/DX keep the caller's values. */
#include "ghidra.h"
extern int FAR s_06b3[];
u32 get_dxax(void);
#pragma aux get_dxax = value [dx ax] modify exact [];
u32 FN x_73f0_0849(int i)
{
  u32 r = get_dxax();
  if (i < 0 || i > 0xd2) return r & 0xffffff00UL;
  return (r & 0xffff0000UL) | (u16)(s_06b3[i] == 0);
}
