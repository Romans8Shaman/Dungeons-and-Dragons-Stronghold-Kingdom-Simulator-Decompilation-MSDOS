#include "ghidra.h"
extern int FN f_12ff_004d();


int FN x_59bd_0b0a(byte param_1,undefined1 param_2)
{
  byte bVar1;
  byte bVar3;
  int iVar2;
  
  bVar1 = f_12ff_004d(param_2);
  bVar3 = (byte)(param_1 + 4 >> 8);
  if (bVar1 + 1 < param_1 + 4) {
    iVar2 = (uint)bVar3 << 8;
  }
  else {
    iVar2 = CONCAT11(bVar3,1);
  }
  return iVar2;
}

