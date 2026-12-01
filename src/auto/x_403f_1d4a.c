#include "ghidra.h"


undefined2 FN x_403f_1d4a(undefined2 param_1,undefined2 param_2,int param_3)
{
  dword dVar1;
  dword b;
  
  if (param_3 != 0) {
    b = 100;
    dVar1 = LXMUL(CONCAT22(param_2,param_1),(ulong)(param_3 + 100));
    dVar1 = LUDIV(dVar1,b);
    param_1 = (undefined2)dVar1;
  }
  return param_1;
}

