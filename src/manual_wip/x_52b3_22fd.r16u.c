/* sks: ret=ax near=0 */
#include "ghidra.h"
extern int FN f_03aa_005b();
extern u16 FN f_52b3_1c9f();

u16 FN x_52b3_22fd(u16 a, u16 b)
{
  int v = f_03aa_005b(a, b);
  if (v == -1) return 0xff00;
  return (f_52b3_1c9f((u8)v) & 0xff00) | 1;
}
