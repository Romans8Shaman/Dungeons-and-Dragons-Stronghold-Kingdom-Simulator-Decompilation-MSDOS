/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u16 FN f_03aa_000b();
extern u16 FN f_1400_0020();

u16 FN x_663c_21f1(u16 a, u16 b)
{
  u16 r = f_03aa_000b(a, b);
  if ((u8)r == 0) return r & 0xff00;
  return (f_1400_0020((a - 9) / 0x30) & 0xff00) | 1;
}
