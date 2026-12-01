#include "ghidra.h"


void FN x_1e00_0bc8(undefined2 *param_1,int param_2)
{
  undefined2 *puVar1;
  undefined2 NP *puVar2;
  
  puVar2 = (undefined2 FAR*)param_1;
  for (; param_2 != 0; param_2 = param_2 + -1) {
    puVar1 = puVar2;
    puVar2 = puVar2 + 1;
    *puVar1 = 0;
  }
  return;
}

