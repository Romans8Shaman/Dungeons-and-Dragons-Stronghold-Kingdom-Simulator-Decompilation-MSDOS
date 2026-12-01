#include "ghidra.h"
extern int FN f_0000_0d07();


uint FN x_5176_01cc(undefined2 param_1)
{
  uint uVar1;
  char local_4;
  byte local_3;
  
  uVar1 = f_0000_0d07(param_1,&local_3);
  if (uVar1 == 1) {
    do {
      uVar1 = f_0000_0d07(param_1,&local_4);
      if (uVar1 != 1) goto LAB_6176_01ed;
    } while (local_4 != '\n');
    uVar1 = (uint)local_3;
  }
  else {
LAB_6176_01ed:
    uVar1 = uVar1 & 0xff00;
  }
  return uVar1;
}

