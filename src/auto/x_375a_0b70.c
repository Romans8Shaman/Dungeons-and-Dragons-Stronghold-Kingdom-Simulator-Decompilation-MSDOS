#include "ghidra.h"
extern int FN f_0000_0776();
extern int FN f_0000_07e7();
extern int FN f_0000_26f8();


int FN x_375a_0b70(undefined2 param_1,undefined2 param_2)
{
  int iVar1;
  int iVar2;
  
  do {
    f_0000_0776();
    iVar1 = f_0000_26f8(param_1,param_2,0x41);
    iVar2 = f_0000_07e7();
    if (iVar1 != -1) {
      return iVar1;
    }
  } while ((iVar2 == 0x20) || (iVar2 == 0x37));
  return -1;
}

