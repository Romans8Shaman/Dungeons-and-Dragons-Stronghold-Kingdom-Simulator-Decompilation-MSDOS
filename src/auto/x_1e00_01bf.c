#include "ghidra.h"


undefined1 FN x_1e00_01bf(undefined1 *param_1,undefined1 param_2,int param_3)
{
  undefined1 NP *puVar1;
  undefined1 NP *puVar2;
  undefined2 uVar3;
  
  out(0x3c8,param_2);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined1 FAR*)param_1;
  do {
    out(0x3c9,*puVar2);
    puVar1 = puVar2 + 2;
    out(0x3c9,puVar2[1]);
    puVar2 = puVar2 + 3;
    out(0x3c9,*puVar1);
    param_3 = param_3 + -1;
  } while (param_3 != 0);
  return NP *puVar1;
}

