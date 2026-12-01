#include "ghidra.h"
extern int FN f_12a6_003e();


undefined2 FN x_2786_049f(undefined1 param_1,undefined1 param_2,undefined1 param_3,byte param_4,byte param_5)
{
  undefined2 uVar1;
  
  if ((param_4 & param_5) == 0) {
    uVar1 = f_12a6_003e(param_1,param_2,param_3);
  }
  else {
    uVar1 = 0xe2;
  }
  return uVar1;
}

