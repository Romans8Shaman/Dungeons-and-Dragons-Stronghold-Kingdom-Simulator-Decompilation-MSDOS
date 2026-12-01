#include "ghidra.h"


void FN x_1e00_005d(int param_1,int param_2,int param_3,int param_4,undefined2 param_5,undefined2 param_6)
{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined1 NP *puVar8;
  undefined1 NP *puVar9;
  
  uVar3 = CONCAT11((char)param_2,(char)((uint)param_2 >> 8));
  puVar8 = ((undefined1 FAR*)MK_DG(uVar3 + (uVar3 >> 2) + param_1));
  iVar4 = (param_4 - param_2) + 1;
  iVar7 = (param_3 - param_1) + 1;
  iVar6 = 0x140 - iVar7;
  puVar9 = puVar8;
  do {
    for (iVar5 = iVar7; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    puVar8 = puVar8 + iVar6;
    puVar9 = puVar9 + iVar6;
    iVar4 = iVar4 + -1;
  } while (iVar4 != 0);
  return;
}

