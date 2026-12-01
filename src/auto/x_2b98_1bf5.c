#include "ghidra.h"
extern int FN f_2b98_1bc1();


int FN x_2b98_1bf5(byte param_1,undefined1 param_2)
{
  byte bVar1;
  int iVar2;
  byte bVar3;
  
  if (param_1 == 0) {
    iVar2 = 0;
  }
  else {
    bVar1 = f_2b98_1bc1(param_2);
    bVar3 = (byte)(bVar1 + 2 >> 8);
    if (bVar1 + 2 < (uint)param_1) {
      iVar2 = (uint)bVar3 << 8;
    }
    else {
      iVar2 = CONCAT11(bVar3,1);
    }
  }
  return iVar2;
}

