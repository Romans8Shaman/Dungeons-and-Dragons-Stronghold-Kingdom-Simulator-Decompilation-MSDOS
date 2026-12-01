#include "ghidra.h"
extern u32 FAR g_8995;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_8a0d;
extern u16 FAR g_8f22;




undefined1 FN x_2786_0159(int param_1,int param_2)
{
  undefined1 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  if ((((param_1 + g_899f < 0x94) &&
       (SCARRY2(param_1,g_899f) == param_1 + g_899f < 0)) &&
      (g_899d - param_2 < 0x3c)) && (param_2 <= g_899d)) {
    uVar2 = (undefined2)((ulong)g_8a0d >> 0x10);
    uVar3 = (undefined2)((ulong)g_8995 >> 0x10);
    g_8f22 =
         (uint)*(byte FAR*)((int)g_8995 +
                         *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + (param_1 + g_899f) * 0x78 +
                                 (g_899d - param_2) * 2))) * 9 + 1);
    uVar1 = *(undefined1 FAR*)
             ((int)g_8995 +
             *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + (param_1 + g_899f) * 0x78 +
                     (g_899d - param_2) * 2))) * 9);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

