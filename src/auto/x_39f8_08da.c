#include "ghidra.h"
extern int FN f_0000_2fa8();


undefined2 FN x_39f8_08da(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4)
{
  undefined2 uVar1;
  int iVar2;
  
  if (param_4 == 0) {
    uVar1 = 1;
  }
  else {
    iVar2 = f_0000_2fa8(param_1,param_2,param_3,param_4);
    if (iVar2 == param_4) {
      uVar1 = 1;
    }
    else {
      uVar1 = 0;
    }
  }
  return uVar1;
}

