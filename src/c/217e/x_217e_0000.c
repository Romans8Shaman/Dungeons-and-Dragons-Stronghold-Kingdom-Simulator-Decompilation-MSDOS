/* sks: ret=dxax near=0 */
/* r16: returns a far pointer (DX:AX). Rounds a far pointer up to the next paragraph
   and returns it normalized as seg:0000. (The r7 C returned only AX = 0.) */
#include "ghidra.h"
void FAR * FN x_217e_0000(u16 off, u16 seg)
{
  if (off & 0xf) { seg++; off &= 0xfff0; }
  seg += off >> 4;
  return MK_FP(seg, 0);
}
