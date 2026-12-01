#include "ghidra.h"


void FN x_1e00_0bad(undefined2 *param_1,undefined2 *param_2,int param_3)
{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 NP *puVar3;
  undefined2 NP *puVar4;
  
  puVar3 = (undefined2 FAR*)param_1;
  puVar4 = (undefined2 FAR*)param_2;
  for (; param_3 != 0; param_3 = param_3 + -1) {
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar2 = *puVar1;
  }
  return;
}

