#include "ghidra.h"
extern u16 FAR g_8a05;




void FN x_2463_237a(int param_1,int param_2,undefined1 param_3)
{
  if ((((param_1 < 0x94) && (-1 < param_1)) && (param_2 < 0x3c)) && (-1 < param_2)) {
    *((undefined1 FAR*)MK_DG((int)g_8a05 + param_2 * 0x94 + param_1)) = param_3;
  }
  return;
}

