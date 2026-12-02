#include "ghidra.h"
extern u16 FAR g_8a09;
extern int FN f_456d_0af5();
extern int FN f_456d_0cdf();




void FN x_456d_0f39(int param_1,int param_2)
{
  uint *puVar1;
  char cVar2;
  byte local_3;
  
  if ((((param_1 < 0x94) && (-1 < param_1)) && (param_2 < 0x3c)) && (-1 < param_2)) {
    puVar1 = ((uint FAR*)MK_DG((int)g_8a09 + param_2 * 0x128 + param_1 * 2));
    *puVar1 = *puVar1 & 0xff0f;
    for (local_3 = 0; local_3 < 4; local_3 = local_3 + 1) {
      cVar2 = f_456d_0af5(param_1,param_2,local_3);
      if (cVar2 != '\0') {
        puVar1 = ((uint FAR*)MK_DG((int)g_8a09 + param_2 * 0x128 + param_1 * 2));
        *puVar1 = *puVar1 | 0x10 << (local_3 & 0x1f);
      }
      cVar2 = f_456d_0cdf(param_1,param_2,local_3);
      if (cVar2 != '\0') {
        puVar1 = ((uint FAR*)MK_DG((int)g_8a09 + param_2 * 0x128 + param_1 * 2));
        *puVar1 = *puVar1 | 0x100 << (local_3 & 0x1f);
      }
    }
  }
  return;
}

