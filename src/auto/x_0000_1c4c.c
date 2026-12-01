#include "ghidra.h"
extern int __near __cdecl n_134a();
extern int __near __cdecl n_1e23();
extern int __near __cdecl n_1e5f();


undefined2 FN x_0000_1c4c(int param_1,int param_2,int param_3,int param_4,int param_5,int param_6)
{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int local_6;
  int local_4;
  
  iVar1 = n_1e5f(param_4,param_3,param_2,param_1);
  if ((iVar1 == 0) ||
     (iVar1 = n_1e5f(param_6 + (param_4 - param_2),param_5 + (param_3 - param_1),param_6,
                            param_5), iVar1 == 0)) {
    return 0;
  }
  local_4 = param_4;
  local_6 = 1;
  iVar1 = param_2;
  if (param_2 < param_6) {
    local_4 = param_2;
    local_6 = -1;
    iVar1 = param_4;
  }
  for (; local_4 + local_6 != iVar1; iVar1 = iVar1 + local_6) {
    uVar2 = n_134a(param_6 + (iVar1 - param_2),param_5);
    uVar3 = n_134a(iVar1,param_1);
    n_1e23((param_3 - param_1) + 1,uVar3,uVar2);
  }
  return 1;
}

