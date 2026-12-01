#include "ghidra.h"


void FN x_1e00_05a9(uint param_1,uint param_2,undefined2 param_3,undefined1 param_4,undefined2 param_5)
{
  undefined1 *puVar1;
  uint uVar2;
  int iVar3;
  undefined1 NP *puVar4;
  
  uVar2 = param_2;
  if (param_2 < param_1) {
    param_2 = param_1;
    param_1 = uVar2;
  }
  uVar2 = CONCAT11((char)param_3,(char)((uint)param_3 >> 8));
  puVar4 = ((undefined1 FAR*)MK_DG(param_1 + uVar2 + (uVar2 >> 2)));
  for (iVar3 = (param_2 - param_1) + 1; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar1 = param_4;
  }
  return;
}

