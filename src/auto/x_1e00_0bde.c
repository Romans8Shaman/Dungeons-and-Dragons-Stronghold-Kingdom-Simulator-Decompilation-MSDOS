#include "ghidra.h"


void FN x_1e00_0bde(int *param_1,undefined1 *param_2)
{
  int *piVar1;
  char NP *pcVar2;
  undefined1 *puVar3;
  undefined1 uVar5;
  int iVar4;
  int iVar6;
  int iVar7;
  int NP *piVar8;
  undefined1 NP *puVar9;
  undefined2 uVar10;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar9 = (undefined1 FAR*)param_2;
  piVar8 = (int FAR*)param_1 + 1;
  iVar4 = *param_1;
  for (iVar7 = iVar4; iVar7 != 0; iVar7 = iVar7 + -1) {
    pcVar2 = (char FAR*)((int)piVar8 + 1);
    uVar5 = (undefined1)((uint)iVar4 >> 8);
    puVar9 = puVar9 + CONCAT11(uVar5,(char)*piVar8) * 3;
    piVar8 = piVar8 + 1;
    iVar4 = CONCAT11(uVar5,*pcVar2);
    if (*pcVar2 == '\0') {
      iVar4 = 0x100;
    }
    for (iVar6 = iVar4 * 3; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar3 = puVar9;
      puVar9 = puVar9 + 1;
      piVar1 = piVar8;
      piVar8 = (int FAR*)((int)piVar8 + 1);
      *puVar3 = (char)*piVar1;
    }
  }
  return;
}

