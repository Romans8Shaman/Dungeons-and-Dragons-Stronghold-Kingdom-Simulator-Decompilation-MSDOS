#include "ghidra.h"
extern int FN f_2463_233e();


int FN x_2463_23f9(int param_1,int param_2)
{
  byte bVar1;
  uint uVar2;
  int iVar3;
  
  bVar1 = f_2463_233e(param_1,param_2);
  uVar2 = (uint)bVar1;
  bVar1 = f_2463_233e(param_1 + 1,param_2);
  iVar3 = uVar2 + bVar1;
  bVar1 = f_2463_233e(param_1,param_2 + 1);
  iVar3 = iVar3 + (uint)bVar1;
  bVar1 = f_2463_233e(param_1 + 1,param_2 + 1);
  return iVar3 + (uint)bVar1;
}

