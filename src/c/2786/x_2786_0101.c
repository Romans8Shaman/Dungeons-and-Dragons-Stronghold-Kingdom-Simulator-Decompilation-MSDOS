#include "ghidra.h"
extern u16 FAR g_0742;
extern int FN f_2786_0000();


int FN x_2786_0101(undefined2 param_1,int param_2,int *param_3)
{
  int iVar1;
  
  iVar1 = f_2786_0000(param_1,param_2);
  *param_3 = iVar1;
  iVar1 = (*param_3 - g_0742) * 3;
  if (iVar1 < 0) {
    iVar1 = (int)(iVar1 * (uint)*((byte FAR*)MK_DG(param_2 + 0x733))) / 0x10;
  }
  else {
    iVar1 = (int)(iVar1 * (uint)*((byte FAR*)MK_DG(param_2 + 0x733))) >> 4;
  }
  return iVar1;
}

