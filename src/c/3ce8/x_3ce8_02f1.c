#include "ghidra.h"


undefined1 FN x_3ce8_02f1(undefined4 param_1)
{
  undefined1 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x04') && (0xb < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    uVar1 = 1;
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x05') && (9 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    uVar1 = 1;
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x06') && (7 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    uVar1 = 1;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

