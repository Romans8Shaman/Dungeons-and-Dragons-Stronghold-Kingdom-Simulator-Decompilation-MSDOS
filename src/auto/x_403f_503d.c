#include "ghidra.h"
extern u8 FAR g_899c;
extern u16 FAR g_899d;
extern u16 FAR g_899f;


undefined2 FN x_403f_503d(byte param_1,byte param_2)
{
  undefined2 uVar1;
  
  if (g_899c == '\0') {
    if (((int)(uint)param_2 < g_899d + -4) || (g_899d < (int)(uint)param_2)) {
      return 0;
    }
  }
  else if (((int)(uint)param_2 < g_899d + -2) || (g_899d < (int)(uint)param_2)) {
    return 0;
  }
  if (((int)(uint)param_1 < g_899f + *((int FAR*)MK_DG((g_899d - (uint)param_2) * 2 + -0x73ed)))
     || (g_899f + *((int FAR*)MK_DG((g_899d - (uint)param_2) * 2 + -0x73ff)) <
         (int)(uint)param_1)) {
    uVar1 = 0;
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}

