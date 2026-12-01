#include "ghidra.h"


void FN x_2b98_11c1(undefined4 param_1)
{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x30))) == '\0') {
    if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x100) == 0) {
      if ((*((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0x80) != 0) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x30))) = 0xc;
        *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x31))) = 0;
      }
    }
    else {
      *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x30))) = 0xd;
      *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x31))) = 5;
    }
  }
  return;
}

