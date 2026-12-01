#include "ghidra.h"


undefined1 FN x_52b3_0088(undefined4 param_1)
{
  undefined1 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x1d) + 0x46))) == '\x04') &&
     (0xc < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))))) {
    uVar1 = 0xc;
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x1d) + 0x46))) == '\x05') &&
          (10 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))))) {
    uVar1 = 10;
  }
  else if ((*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x1d) + 0x46))) == '\x06') &&
          (8 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf))))) {
    uVar1 = 8;
  }
  else {
    uVar1 = *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)*(undefined4 *)(iVar2 + 0x17) + 0xf)));
  }
  return uVar1;
}

