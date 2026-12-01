#include "ghidra.h"


void FN x_1e00_0a24(undefined4 param_1,int param_2,int param_3,int param_4,int param_5,uint param_6)
{
  int iVar1;
  int iVar2;
  uint NP *puVar3;
  uint NP *puVar4;
  
  puVar3 = (uint FAR*)((int)param_1 + param_2 * 2 + param_3 * 0x128);
  iVar1 = (param_5 - param_3) + 1;
  do {
    iVar2 = (param_4 - param_2) + 1;
    puVar4 = puVar3;
    do {
      *puVar4 = *puVar4 | param_6;
      puVar4 = puVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
    puVar3 = puVar3 + 0x94;
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  return;
}

