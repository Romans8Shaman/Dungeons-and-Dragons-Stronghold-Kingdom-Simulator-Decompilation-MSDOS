#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_8a21;
extern u16 FAR g_8a23;
extern int FN f_12c4_0034();
extern int FN f_12c4_0057();


void FN x_3ce8_0519(undefined2 param_1,undefined2 param_2,int param_3,undefined1 param_4)
{
  int iVar1;
  
  iVar1 = f_12c4_0034(param_1,param_2,g_8a21,g_8a23);
  g_042c = param_3 - iVar1;
  f_12c4_0057(param_1,param_2,g_8a21,g_8a23,0xde,CONCAT11(0x24,param_4));
  return;
}

