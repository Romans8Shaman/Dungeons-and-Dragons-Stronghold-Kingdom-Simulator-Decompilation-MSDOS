/* sks: ret=dxax near=0 */
/* r16t: sprintf-style wrapper: f_0000_2ca1(buf, fmt, &args) (Borland RTL vsprintf);
   returns buf (DX:AX). */
#include "ghidra.h"
extern void FN f_0000_2ca1();
u32 FN x_375a_09df(u16 bo, u16 bs, u16 fo, u16 fs, ...)
{
  f_0000_2ca1(bo, bs, fo, fs, (void FAR*)(&fs + 1));
  return ((u32)bs << 16) | bo;
}
