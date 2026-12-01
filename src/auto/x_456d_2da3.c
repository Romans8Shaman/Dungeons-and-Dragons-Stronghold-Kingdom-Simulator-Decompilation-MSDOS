#include "ghidra.h"
extern u16 FAR g_8a09;
extern int FN f_1379_0043();




int FN x_456d_2da3(int param_1,int param_2)
{
  int iVar1;
  int iVar2;
  
  if ((*((uint FAR*)MK_DG(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x128)) & 3) != 0) {
    iVar1 = f_1379_0043(param_1);
    for (iVar2 = 0; iVar2 < 4; iVar2 = iVar2 + 1) {
      if ((*((uint FAR*)MK_DG(param_2 * 0x128 + g_8a09 + (iVar1 + iVar2) * 2 + 0x124)) & 3) == 0) {
        return iVar1 + iVar2 + -2;
      }
    }
    param_1 = -1;
  }
  return param_1;
}

