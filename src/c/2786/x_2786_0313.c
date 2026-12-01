#include "ghidra.h"
extern int FN f_12a6_0043();


void FN x_2786_0313(undefined2 *param_1)
{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 FAR*)param_1;
  f_12a6_0043(*param_1,puVar1[1],puVar1[2],puVar1[3],puVar1[4],0xa000);
  return;
}

