#include "ghidra.h"
extern int FN f_0000_26d7();


void FN x_5c75_0736(int param_1,undefined2 param_2)
{
  byte bVar1;
  byte NP *pbVar2;
  
  f_0000_26d7(param_1 + 0x210,param_2,param_1 + 0xf0,param_2,0xf0);
  for (pbVar2 = ((byte FAR*)MK_DG(0x0)); pbVar2 < ((byte FAR*)MK_DG(0xfa00)); pbVar2 = pbVar2 + 1) {
    bVar1 = *pbVar2;
    if ((0x4f < bVar1) && (bVar1 < 0xa0)) {
      *pbVar2 = bVar1 + 0x60;
    }
  }
  return;
}

