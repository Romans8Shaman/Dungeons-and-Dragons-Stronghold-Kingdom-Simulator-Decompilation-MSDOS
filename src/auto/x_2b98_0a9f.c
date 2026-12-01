#include "ghidra.h"
extern int FN f_2b98_0a53();


void FN x_2b98_0a9f(undefined4 param_1)
{
  undefined4 uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x1d)));
  if ((*((uint FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x40))) & 4) == 0) {
    f_2b98_0a53((int)param_1,uVar2);
  }
  return;
}

