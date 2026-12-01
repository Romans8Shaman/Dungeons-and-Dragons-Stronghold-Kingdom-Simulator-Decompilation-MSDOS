#include "ghidra.h"


char FN x_3ce8_0340(undefined4 param_1)
{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x04') && (0xb < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))) + '7';
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x05') && (9 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))) + '9';
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x2f))) == '\x06') && (7 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))))) {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + 0x30))) + '9';
  }
  else {
    cVar1 = '0';
  }
  return cVar1;
}

