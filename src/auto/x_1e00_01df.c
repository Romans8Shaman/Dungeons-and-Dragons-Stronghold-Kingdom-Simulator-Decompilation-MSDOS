#include "ghidra.h"


undefined1 FN x_1e00_01df(undefined1 *param_1)
{
  undefined1 NP *puVar1;
  int iVar2;
  undefined1 NP *puVar3;
  undefined2 uVar4;
  
  out(0x3c8,0);
  iVar2 = 0x100;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined1 FAR*)param_1;
  do {
    out(0x3c9,*puVar3);
    puVar1 = puVar3 + 2;
    out(0x3c9,puVar3[1]);
    puVar3 = puVar3 + 3;
    out(0x3c9,*puVar1);
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  return NP *puVar1;
}

