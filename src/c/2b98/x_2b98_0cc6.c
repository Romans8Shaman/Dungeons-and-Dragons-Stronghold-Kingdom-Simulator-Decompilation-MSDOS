#include "ghidra.h"


byte FN x_2b98_0cc6(undefined4 param_1)
{
  byte bVar1;
  
  bVar1 = (byte)((*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x36))) / 6) % 6);
  if (4 < bVar1) {
    bVar1 = bVar1 - 6;
  }
  return bVar1;
}

