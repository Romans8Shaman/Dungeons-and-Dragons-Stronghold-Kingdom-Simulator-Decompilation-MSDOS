#include "ghidra.h"
extern int FN f_1379_0043();
extern int FN f_3ce8_2acd();


undefined2 FN x_2f6d_23ab(int *param_1,undefined2 param_2,byte param_3,undefined1 param_4)
{
  char cVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  if ((param_3 & 1) == 0) {
    uVar2 = f_3ce8_2acd(*param_1,param_2,param_3,param_4);
  }
  else {
    iVar5 = *param_1;
    do {
      cVar1 = f_3ce8_2acd(*param_1,param_2,param_3,param_4);
      if (cVar1 != '\0') {
        return 1;
      }
      iVar5 = iVar5 + *((char FAR*)MK_DG(param_3 + 0x885));
      iVar3 = f_1379_0043(*param_1);
      iVar4 = f_1379_0043(iVar5);
    } while (iVar3 == iVar4);
    *param_1 = iVar5;
    uVar2 = 0;
  }
  return uVar2;
}

