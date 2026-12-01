#include "ghidra.h"
extern int FN f_456d_2da3();


int FN x_456d_2e2b(int param_1,undefined2 param_2)
{
  int iVar1;
  
  iVar1 = f_456d_2da3(param_1,param_2);
  if (iVar1 < 0) {
    iVar1 = param_1;
  }
  return iVar1;
}

