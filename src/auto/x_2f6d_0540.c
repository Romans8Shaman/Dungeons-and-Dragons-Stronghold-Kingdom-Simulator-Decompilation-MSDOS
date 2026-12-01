#include "ghidra.h"
extern u16 FAR g_9014;
extern int FN f_0000_0938();
extern int FN f_0000_09c4();
extern int FN f_2f6d_0451();


undefined2 FN x_2f6d_0540(undefined2 param_1,undefined1 param_2)
{
  undefined2 uVar1;
  undefined2 uVar2;
  
  g_9014 = f_2f6d_0451(param_2);
  uVar2 = 0;
  uVar1 = f_0000_0938(0x51,0);
  uVar1 = f_0000_09c4(0x1000,uVar1,uVar2);
  return uVar1;
}

