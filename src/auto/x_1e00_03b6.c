#include "ghidra.h"


int FN x_1e00_03b6(byte *param_1,byte *param_2,int param_3)
{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  byte *pbVar4;
  uint uVar5;
  byte NP *pbVar6;
  byte NP *pbVar7;
  byte NP *pbVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar8 = (byte FAR*)param_2 + param_3 + -1;
  pbVar7 = (byte FAR*)param_1;
  do {
    do {
      pbVar6 = pbVar7;
      pbVar7 = pbVar6 + 1;
      bVar2 = *pbVar6;
    } while (bVar2 == 0x80);
    if (bVar2 < 0x80) {
      uVar5 = (uint)(byte)(bVar2 + 1);
      do {
        pbVar1 = pbVar7;
        pbVar7 = pbVar7 + 1;
        pbVar4 = pbVar8;
        pbVar8 = pbVar8 + -1;
        *pbVar4 = *pbVar1;
        uVar5 = uVar5 - 1;
      } while (uVar5 != 0);
    }
    else {
      pbVar1 = pbVar7;
      pbVar7 = pbVar6 + 2;
      bVar3 = *pbVar1;
      for (uVar5 = (uint)(byte)((bVar2 ^ 0xff) + 2); uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar1 = pbVar8;
        pbVar8 = pbVar8 + -1;
        *pbVar1 = bVar3;
      }
    }
  } while ((byte FAR*)param_2 <= pbVar8);
  return (int)pbVar7 - (int)(byte FAR*)param_1;
}

