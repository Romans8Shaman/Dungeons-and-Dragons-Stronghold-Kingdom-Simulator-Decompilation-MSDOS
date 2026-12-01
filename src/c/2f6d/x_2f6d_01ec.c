#include "ghidra.h"
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;
extern int FN f_2f6d_007e();
extern int FN f_2f6d_00d8();


undefined2 FN x_2f6d_01ec(int param_1,int param_2)
{
  char cVar1;
  undefined2 uVar2;
  
  cVar1 = f_2f6d_007e(param_1,param_2);
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    cVar1 = f_2f6d_00d8(param_1,param_2);
    if (cVar1 == '\0') {
      uVar2 = 0;
    }
    else if ((*(byte FAR*)((uint)*(byte FAR*)((int)g_8995 +
                                       *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + param_1 * 0x78 + param_2 * 2))) *
                                       9) * 0x27 + 0x11e) & 3) == 3) {
      uVar2 = 0;
    }
    else {
      uVar2 = 1;
    }
  }
  return uVar2;
}

