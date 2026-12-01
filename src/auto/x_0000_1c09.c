#include "ghidra.h"
extern int __near __cdecl n_134a();
extern int __near __cdecl n_1e23();


undefined2 FN x_0000_1c09(int param_1,int param_2,int param_3,int param_4,int param_5,undefined2 param_6)
{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = (param_3 - param_1) + 1;
  for (; param_2 <= param_4; param_2 = param_2 + 1) {
    uVar2 = n_134a(param_2,param_1);
    n_1e23(iVar1,param_5,param_6,uVar2);
    param_5 = param_5 + iVar1 * 2;
  }
  return 1;
}

