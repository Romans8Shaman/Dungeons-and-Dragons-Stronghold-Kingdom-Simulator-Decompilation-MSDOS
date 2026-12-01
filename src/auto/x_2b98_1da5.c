#include "ghidra.h"
extern int FN f_2b98_0c9f();


undefined1 FN x_2b98_1da5(undefined4 param_1,undefined4 param_2)
{
  undefined4 uVar1;
  undefined1 uVar2;
  char cVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 FAR*)((int)param_1 + 0x1d);
  if ((*(uint FAR*)((int)uVar1 + 0x3c) & 2) == 0) {
    uVar2 = 1;
  }
  else {
    cVar3 = f_2b98_0c9f((int)param_1,uVar4);
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    uVar1 = *(undefined4 FAR*)((int)param_2 + 0x1d);
    if (((*(uint FAR*)((int)uVar1 + 0x40) & 0x40) == 0) || ('\x01' < cVar3)) {
      uVar1 = *(undefined4 FAR*)((int)param_2 + 0x1d);
      if (((*(uint FAR*)((int)uVar1 + 0x3e) & 8) == 0) || ('\0' < cVar3)) {
        uVar2 = 1;
      }
      else {
        uVar2 = 0;
      }
    }
    else {
      uVar2 = 0;
    }
  }
  return uVar2;
}

