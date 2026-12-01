#include "ghidra.h"
extern u32 FAR g_8a09;




uint FN x_2f6d_027d(int param_1,int param_2,byte param_3,char param_4)
{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  
  iVar1 = (int)*((char FAR*)MK_DG(param_3 + 0x885));
  if ((((param_1 + iVar1 < 2) ||
       (iVar1 = (int)*((char FAR*)MK_DG(param_3 + 0x889)), SCARRY2(param_2,iVar1) != param_2 + iVar1 < 0)) ||
      (iVar1 = (int)*((char FAR*)MK_DG(param_3 + 0x885)), 0x91 < param_1 + iVar1)) ||
     (iVar1 = (int)*((char FAR*)MK_DG(param_3 + 0x889)), 0x39 < param_2 + iVar1)) {
    uVar2 = CONCAT11((char)((uint)iVar1 >> 8),1);
  }
  else {
    uVar3 = (undefined2)((ulong)g_8a09 >> 0x10);
    uVar2 = *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2))) >> (param_3 + 4 & 0x1f);
    if (((uVar2 & 1) == 0) || (param_4 != '\0')) {
      uVar2 = (uint)((byte)uVar2 & 1);
    }
    else {
      uVar2 = *((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2))) >> (param_3 + 8 & 0x1f)
              & 0xff01 ^ 1;
    }
  }
  return uVar2;
}

