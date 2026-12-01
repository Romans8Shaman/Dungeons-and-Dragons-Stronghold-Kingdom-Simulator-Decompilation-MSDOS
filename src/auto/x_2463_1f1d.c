#include "ghidra.h"
extern u32 FAR g_8a05;




uint FN x_2463_1f1d(int param_1,int param_2)
{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = param_2 * 0x94;
  uVar3 = (undefined2)((ulong)g_8a05 >> 0x10);
  iVar2 = (int)g_8a05;
  if ((((*((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(iVar2 + uVar1 + param_1))) == '\0') ||
       (uVar1 = param_2 * 0x94, *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(iVar2 + uVar1 + param_1 + 1))) == '\0')) ||
      (uVar1 = param_2 * 0x94 + iVar2, *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(uVar1 + param_1 + 0x94))) == '\0')) ||
     (uVar1 = param_2 * 0x94 + iVar2, *((char FAR*)MK_FP((u16)((u32)(g_8a05)>>16),(u16)(uVar1 + param_1 + 0x94))) == '\0')) {
    uVar1 = uVar1 & 0xff00;
  }
  else {
    uVar1 = CONCAT11((char)(uVar1 >> 8),1);
  }
  return uVar1;
}

