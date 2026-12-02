#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a05;




int FN x_2786_0000(int param_1,int param_2)
{
  int iVar1;
  
  if ((((param_1 + g_899f < 0x94) &&
       (SCARRY2(param_1,g_899f) == param_1 + g_899f < 0)) &&
      (g_899d - param_2 < 0x3c)) && (param_2 <= g_899d)) {
    iVar1 = (int)*((char FAR*)MK_DG((int)g_8a05 + (g_899d - param_2) * 0x94 + param_1 +
                          g_899f));
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}

