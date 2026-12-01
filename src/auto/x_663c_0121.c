#include "ghidra.h"
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;


undefined1 FN x_663c_0121(int param_1,int param_2)
{
  undefined1 uVar1;
  
  if ((((param_1 < 0x94) && (-1 < param_1)) && (param_2 < 0x3c)) && (-1 < param_2)) {
    uVar1 = *(undefined1 FAR*)
             ((int)g_8995 + *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + param_1 * 0x78 + param_2 * 2))) * 9);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

