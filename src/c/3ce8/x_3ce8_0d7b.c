#include "ghidra.h"


undefined2 FN x_3ce8_0d7b(byte param_1,undefined4 param_2)
{
  byte bVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  if (*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + (uint)param_1 + 0x29))) < 0x12) {
    for (bVar1 = 0; bVar1 < 3; bVar1 = bVar1 + 1) {
      if ((10 < *((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + (uint)bVar1 + 0x29)))) && (param_1 != bVar1)) {
        return 1;
      }
    }
  }
  return 0;
}

