#include "ghidra.h"
extern u32 FAR g_8a09;




undefined2 FN x_663c_215a(int param_1,int param_2)
{
  undefined2 uVar1;
  
  if ((((param_1 < 0) || (param_2 < 0)) || (0x93 < param_1 + 1)) || (0x3b < param_2 + 1)) {
    uVar1 = 2;
  }
  else {
    uVar1 = (undefined2)((ulong)g_8a09 >> 0x10);
    if ((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2))) & 3) == 3) {
      uVar1 = 2;
    }
    else if ((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2))) & 3) == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = 1;
    }
  }
  return uVar1;
}

