#include "ghidra.h"


void FN x_1e00_0aac(byte *param_1,byte *param_2)
{
  byte bVar1;
  byte *pbVar2;
  byte *pbVar3;
  uint uVar4;
  byte bVar5;
  int iVar6;
  byte NP *pbVar7;
  byte NP *pbVar8;
  byte NP *pbVar9;
  byte NP *pbVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  pbVar7 = (byte FAR*)param_1;
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar9 = (byte FAR*)param_2;
  iVar6 = 200;
  do {
    pbVar8 = pbVar7 + 1;
    pbVar10 = pbVar9;
    for (bVar5 = *pbVar7; pbVar7 = pbVar8, bVar5 != 0; bVar5 = bVar5 - 1) {
      while( true ) {
        pbVar8 = pbVar7 + 1;
        bVar1 = *pbVar7;
        uVar4 = (uint)bVar1;
        if ((char)bVar1 < '\0') break;
        pbVar7 = pbVar7 + 2;
        bVar1 = *pbVar8;
        for (; uVar4 != 0; uVar4 = uVar4 - 1) {
          pbVar2 = pbVar10;
          pbVar10 = pbVar10 + 1;
          *pbVar2 = bVar1;
        }
        bVar5 = bVar5 - 1;
        if (bVar5 == 0) goto LAB_2e00_0ae8;
      }
      for (uVar4 = (uint)(byte)-bVar1; uVar4 != 0; uVar4 = uVar4 - 1) {
        pbVar3 = pbVar10;
        pbVar10 = pbVar10 + 1;
        pbVar2 = pbVar8;
        pbVar8 = pbVar8 + 1;
        *pbVar3 = *pbVar2;
      }
    }
LAB_2e00_0ae8:
    pbVar9 = pbVar9 + 0x140;
    iVar6 = iVar6 + -1;
    if (iVar6 == 0) {
      return;
    }
  } while( true );
}

