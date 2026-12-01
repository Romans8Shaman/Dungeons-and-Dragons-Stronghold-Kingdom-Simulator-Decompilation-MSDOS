#include "ghidra.h"
extern int FN f_59bd_01e7();


void FN x_59bd_0229(undefined4 param_1)
{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x2b))) & 0xae4) == 0) {
    f_59bd_01e7((int)param_1,uVar1);
  }
  return;
}

