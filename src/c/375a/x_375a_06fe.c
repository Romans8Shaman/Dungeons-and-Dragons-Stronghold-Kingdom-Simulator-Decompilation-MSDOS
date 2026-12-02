/* sks: ret=dxax near=0 */
/* r16: returns entry i of the far-pointer table at s_0ef4:1320 (DX:AX). */
#include "ghidra.h"
extern char FAR s_0ef4[];
void FAR * FN x_375a_06fe(int i)
{
  return ((void FAR* FAR*)(s_0ef4 + 0x1320))[i];
}
