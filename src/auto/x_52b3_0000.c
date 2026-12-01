#include "ghidra.h"


char FN x_52b3_0000(undefined4 param_1)
{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x1d) + 0x46))) == '\x04') &&
     (0xb < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))))) {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))) + '7';
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x1d) + 0x46))) == '\x05') &&
          (9 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))))) {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))) + '9';
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x1d) + 0x46))) == '\x06') &&
          (7 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))))) {
    cVar1 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))) + '9';
  }
  else {
    cVar1 = '0';
  }
  return cVar1;
}

