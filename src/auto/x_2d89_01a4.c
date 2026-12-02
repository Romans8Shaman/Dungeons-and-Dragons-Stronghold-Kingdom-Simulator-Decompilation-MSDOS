#include "ghidra.h"
extern u16 FAR g_8a05;
extern u16 FAR g_900e;
extern u16 FAR g_9010;




int FN x_2d89_01a4(int param_1,int param_2)
{
  int iVar1;
  
  if ((((param_1 + g_9010 < 0x94) &&
       (SCARRY2(param_1,g_9010) == param_1 + g_9010 < 0)) &&
      (g_900e + param_2 < 0x3c)) &&
     (SCARRY2(g_900e,param_2) == g_900e + param_2 < 0)) {
    iVar1 = (int)*((char FAR*)MK_DG((int)g_8a05 + (g_900e + param_2) * 0x94 + param_1 +
                          g_9010));
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}

