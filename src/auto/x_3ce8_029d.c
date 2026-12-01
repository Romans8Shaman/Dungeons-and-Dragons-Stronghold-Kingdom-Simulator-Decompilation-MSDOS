#include "ghidra.h"


undefined1 FN x_3ce8_029d(undefined4 param_1)
{
  undefined1 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x04') && (0xc < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    uVar1 = 0xc;
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x05') && (10 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    uVar1 = 10;
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x06') && (8 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    uVar1 = 8;
  }
  else {
    uVar1 = *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30)));
  }
  return uVar1;
}

