#include "ghidra.h"
extern int FN f_4f37_0813();


void FN x_4f37_0aac(undefined4 param_1,int param_2)
{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  if (param_2 < 0xfa) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    puVar1 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + param_2 * 4)));
    f_4f37_0813(0xeb,param_2 * 0xe + 0x3c,*puVar1,puVar1[1]);
  }
  return;
}

