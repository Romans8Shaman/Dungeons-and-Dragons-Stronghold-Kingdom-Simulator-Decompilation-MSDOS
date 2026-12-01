#include "ghidra.h"
extern u32 FAR g_8995;
extern u16 FAR g_8a09;
extern int FN f_1379_0043();




uint FN x_6c74_2e8e(int param_1)
{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)g_8995 >> 0x10);
  iVar5 = (int)g_8995;
  if (*((char FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)(iVar5 + param_1 * 9 + 2))) == -1) {
    uVar2 = param_1 * 9 & 0xff00;
  }
  else {
    bVar4 = *((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)(iVar5 + param_1 * 9 + 2)));
    uVar1 = *((undefined4 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((uint)bVar4 << 2)));
    if (*((char FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x3f))) == '\0') {
      iVar5 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)(iVar5 + param_1 * 9 + 4))));
      uVar2 = *((uint FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + param_1 * 9 + 6)));
      uVar7 = 0;
      uVar3 = uVar2;
      for (iVar6 = 0; iVar6 < 4; iVar6 = iVar6 + 1) {
        uVar3 = *((uint FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8a09 + uVar2 * 0x128 + (iVar5 + iVar6) * 2 + -4))) & 0x1000;
        uVar7 = uVar7 | uVar3;
      }
      bVar4 = (byte)(uVar3 >> 8);
      if (uVar7 == 0) {
        uVar2 = CONCAT11(bVar4,1);
      }
      else {
        uVar2 = (uint)bVar4 << 8;
      }
    }
    else {
      uVar2 = (uint)(bVar4 >> 6) << 8;
    }
  }
  return uVar2;
}

