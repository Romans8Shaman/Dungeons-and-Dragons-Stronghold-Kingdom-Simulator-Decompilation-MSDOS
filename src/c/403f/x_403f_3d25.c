#include "ghidra.h"
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;
extern int FN f_136f_0039();


uint FN x_403f_3d25(int param_1,int param_2)
{
  uint uVar1;
  int iVar2;
  
  uVar1 = *((uint FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + param_1 * 0x78 + param_2 * 2)));
  if (uVar1 < 0xf8) {
    iVar2 = f_136f_0039(param_1,param_2);
    if (iVar2 == -1) {
      uVar1 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + uVar1 * 9)));
      if (((*(uint FAR*)(uVar1 * 0x27 + 0x121) & 2) == 0) &&
         ((*(uint FAR*)(uVar1 * 0x27 + 0x121) & 0x20) == 0)) {
        uVar1 = 0;
      }
    }
    else {
      uVar1 = 0;
    }
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

