#include "ghidra.h"
extern char FAR g_240d[];
extern int FN f_0000_2d9b();
extern int FN f_0000_2fa8();


void FN x_354f_10c5(undefined2 param_1,int param_2,int param_3)
{
  undefined2 uVar1;
  
  if (param_2 != 0 || param_3 != 0) {
    uVar1 = f_0000_2d9b(param_2,param_3);
    f_0000_2fa8(param_1,param_2,param_3,uVar1);
  }
  f_0000_2fa8(param_1,0x273a,(char FAR*)g_240d + 3,2);
  return;
}

