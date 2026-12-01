#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern int FN f_1379_0043();


undefined2 FN x_456d_05db(undefined2 param_1,int param_2)
{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  iVar1 = f_1379_0043(param_1);
  iVar2 = f_1379_0043(g_899f);
  if ((iVar1 == iVar2) && (g_899d == param_2)) {
    uVar3 = 1;
  }
  else {
    uVar3 = 0;
  }
  return uVar3;
}

