#include "ghidra.h"


void FN x_1e00_09c9(int param_1,int param_2,byte param_3,undefined1 param_4,int *param_5)
{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  
  iVar3 = param_2;
  if (param_2 < param_1) {
    iVar3 = param_1;
    param_1 = param_2;
  }
  uVar6 = (undefined2)((ulong)param_5 >> 0x10);
  piVar4 = (int FAR*)param_5;
  if (param_1 < *param_5) {
    param_1 = *param_5;
  }
  if (piVar4[2] < iVar3) {
    iVar3 = piVar4[2];
  }
  if (((param_1 <= iVar3) && (*((byte FAR*)MK_DG(piVar4 + 1)) <= param_3)) &&
     (param_3 <= *((byte FAR*)MK_DG(piVar4 + 3)))) {
    puVar5 = (undefined1 FAR*)(param_1 + (uint)param_3 * 0x140);
    iVar2 = piVar4[4];
    for (iVar3 = (iVar3 - param_1) + 1; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = param_4;
    }
  }
  return;
}

