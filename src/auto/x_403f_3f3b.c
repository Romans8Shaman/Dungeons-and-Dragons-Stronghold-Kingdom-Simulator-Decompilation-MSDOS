#include "ghidra.h"
extern u16 FAR g_8a09;
extern int FN f_403f_0000();




undefined2 FN x_403f_3f3b(int param_1,int param_2,uint param_3)
{
  char cVar1;
  undefined2 uVar2;
  
  cVar1 = f_403f_0000(param_1,param_2);
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else if ((*((uint FAR*)MK_DG((int)g_8a09 + param_2 * 0x128 + param_1 * 2)) & param_3) == 0) {
    uVar2 = 1;
  }
  else {
    uVar2 = 0;
  }
  return uVar2;
}

