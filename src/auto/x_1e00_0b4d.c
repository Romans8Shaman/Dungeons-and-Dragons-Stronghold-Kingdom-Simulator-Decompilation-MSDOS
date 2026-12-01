#include "ghidra.h"


int FN x_1e00_0b4d(int *param_1)
{
  undefined1 NP *puVar1;
  int NP *piVar2;
  undefined1 uVar4;
  int iVar3;
  int iVar5;
  int iVar6;
  int NP *piVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = 0;
  piVar7 = (int FAR*)param_1 + 1;
  iVar3 = *param_1;
  for (iVar6 = iVar3; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar1 = (undefined1 FAR*)((int)piVar7 + 1);
    uVar4 = (undefined1)((uint)iVar3 >> 8);
    iVar9 = iVar8 + CONCAT11(uVar4,(char)*piVar7);
    piVar7 = piVar7 + 1;
    iVar5 = CONCAT11(uVar4,*puVar1);
    if (iVar5 == 0) {
      iVar5 = 0x100;
    }
    do {
      out(0x3c8,(char)iVar9);
      iVar8 = iVar9 + 1;
      out(0x3c9,(char)*piVar7);
      piVar2 = piVar7 + 1;
      out(0x3c9,*(undefined1 FAR*)((int)piVar7 + 1));
      piVar7 = (int FAR*)((int)piVar7 + 3);
      iVar3 = CONCAT11((char)((uint)iVar9 >> 8),(char)*piVar2);
      out(0x3c9,(char)*piVar2);
      iVar5 = iVar5 + -1;
      iVar9 = iVar8;
    } while (iVar5 != 0);
  }
  return iVar3;
}

