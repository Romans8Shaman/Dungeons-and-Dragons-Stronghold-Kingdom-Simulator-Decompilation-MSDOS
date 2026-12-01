#include "ghidra.h"
extern int FN f_12ff_004d();


undefined2 FN x_59bd_0a45(byte param_1,undefined1 param_2)
{
  byte bVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  
  bVar1 = f_12ff_004d(param_2);
  if (bVar1 + 2 < (uint)param_1) {
    uVar2 = CONCAT11((char)(bVar1 + 2 >> 8),0xd);
  }
  else if (bVar1 + 2 == (uint)param_1) {
    uVar2 = CONCAT11((char)(bVar1 + 2 >> 8),0xb);
  }
  else {
    uVar3 = (undefined1)(bVar1 + 1 >> 8);
    if (bVar1 + 1 == (uint)param_1) {
      uVar2 = CONCAT11(uVar3,9);
    }
    else if (bVar1 == param_1) {
      uVar2 = CONCAT11(uVar3,7);
    }
    else {
      uVar2 = CONCAT11(uVar3,2);
    }
  }
  return uVar2;
}

