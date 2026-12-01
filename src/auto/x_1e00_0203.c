#include "ghidra.h"


int FN x_1e00_0203(byte *param_1,byte *param_2,int param_3)
{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  byte *pbVar4;
  uint uVar5;
  byte NP *pbVar6;
  byte NP *pbVar7;
  byte NP *pbVar8;
  byte NP *pbVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar9 = (byte FAR*)param_2;
  pbVar6 = pbVar9 + param_3;
  pbVar8 = (byte FAR*)param_1;
  do {
    do {
      pbVar7 = pbVar8;
      pbVar8 = pbVar7 + 1;
      bVar2 = *pbVar7;
    } while (bVar2 == 0x80);
    if (bVar2 < 0x80) {
      for (uVar5 = (uint)(byte)(bVar2 + 1); uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar4 = pbVar9;
        pbVar9 = pbVar9 + 1;
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + 1;
        *pbVar4 = *pbVar1;
      }
    }
    else {
      pbVar1 = pbVar8;
      pbVar8 = pbVar7 + 2;
      bVar3 = *pbVar1;
      for (uVar5 = (uint)(byte)((bVar2 ^ 0xff) + 2); uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar1 = pbVar9;
        pbVar9 = pbVar9 + 1;
        *pbVar1 = bVar3;
      }
    }
  } while (pbVar9 < pbVar6);
  return (int)pbVar8 - (int)(byte FAR*)param_1;
}

