#include "ghidra.h"


uint FN x_2b98_0d4d(uint *param_1,int *param_2)
{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  
  uVar2 = *param_1;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if ((int)uVar2 < *param_2) {
    if (*((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)(int *)param_2 + 0xf))) != '\0') {
      return CONCAT11((char)(uVar2 >> 8),1);
    }
  }
  else {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)(int *)param_2 + 0xf)));
    uVar2 = (uint)cVar1;
    if (uVar2 == 0) {
      return CONCAT11(cVar1 >> 7,1);
    }
  }
  return uVar2 & 0xff00;
}

