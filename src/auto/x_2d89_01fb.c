#include "ghidra.h"
extern u16 FAR g_8a09;
extern u16 FAR g_900e;
extern u16 FAR g_9010;




undefined2 FN x_2d89_01fb(int param_1,int param_2)
{
  undefined2 uVar1;
  
  if ((((param_1 + g_9010 < 0x94) &&
       (SCARRY2(param_1,g_9010) == param_1 + g_9010 < 0)) &&
      (g_900e + param_2 < 0x3c)) &&
     (SCARRY2(g_900e,param_2) == g_900e + param_2 < 0)) {
    uVar1 = *(undefined2 FAR*)
             ((int)g_8a09 + (g_900e + param_2) * 0x128 +
             (param_1 + g_9010) * 2);
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}

