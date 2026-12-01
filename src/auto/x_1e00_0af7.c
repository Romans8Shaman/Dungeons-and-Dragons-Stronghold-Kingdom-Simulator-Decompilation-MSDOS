#include "ghidra.h"


void FN x_1e00_0af7(int *param_1,undefined4 param_2)
{
  byte *pbVar1;
  byte NP *pbVar2;
  byte bVar3;
  byte bVar4;
  byte *pbVar5;
  uint uVar6;
  byte bVar7;
  int iVar8;
  byte NP *pbVar9;
  byte NP *pbVar10;
  byte NP *pbVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar10 = (byte FAR*)((int)param_2 + *param_1 * 0x140);
  pbVar9 = (byte FAR*)((int FAR*)param_1 + 2);
  iVar8 = ((int FAR*)param_1)[1];
  do {
    pbVar11 = pbVar10;
    for (bVar7 = *pbVar9; pbVar9 = pbVar9 + 1, bVar7 != 0; bVar7 = bVar7 - 1) {
      while( true ) {
        pbVar2 = pbVar9 + 1;
        pbVar11 = pbVar11 + *pbVar9;
        pbVar9 = pbVar9 + 2;
        bVar3 = *pbVar2;
        uVar6 = (uint)bVar3;
        if ((char)bVar3 < '\0') break;
        for (; uVar6 != 0; uVar6 = uVar6 - 1) {
          pbVar5 = pbVar11;
          pbVar11 = pbVar11 + 1;
          pbVar1 = pbVar9;
          pbVar9 = pbVar9 + 1;
          *pbVar5 = *pbVar1;
        }
        bVar7 = bVar7 - 1;
        if (bVar7 == 0) goto LAB_2e00_0b3e;
      }
      bVar4 = *pbVar9;
      for (uVar6 = (uint)(byte)-bVar3; uVar6 != 0; uVar6 = uVar6 - 1) {
        pbVar1 = pbVar11;
        pbVar11 = pbVar11 + 1;
        *pbVar1 = bVar4;
      }
    }
LAB_2e00_0b3e:
    pbVar10 = pbVar10 + 0x140;
    iVar8 = iVar8 + -1;
    if (iVar8 == 0) {
      return;
    }
  } while( true );
}

