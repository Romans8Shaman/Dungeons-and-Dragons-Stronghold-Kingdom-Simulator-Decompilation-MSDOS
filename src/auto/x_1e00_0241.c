#include "ghidra.h"


int FN x_1e00_0241(byte *param_1,byte *param_2,int param_3)
{
  byte *pbVar1;
  byte bVar2;
  uint uVar3;
  byte NP *pbVar4;
  byte NP *pbVar5;
  byte NP *pbVar6;
  byte NP *pbVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar7 = (byte FAR*)param_2;
  pbVar4 = pbVar7 + param_3;
  pbVar6 = (byte FAR*)param_1;
  do {
    do {
      pbVar5 = pbVar6;
      pbVar6 = pbVar5 + 1;
      bVar2 = *pbVar5;
    } while (bVar2 == 0x80);
    if (bVar2 < 0x80) {
      uVar3 = (uint)(byte)(bVar2 + 1);
      do {
        pbVar1 = pbVar6;
        pbVar6 = pbVar6 + 1;
        if (*pbVar1 != 0) {
          *pbVar7 = *pbVar1;
        }
        pbVar7 = pbVar7 + 1;
        uVar3 = uVar3 - 1;
      } while (uVar3 != 0);
    }
    else {
      uVar3 = (uint)(byte)((bVar2 ^ 0xff) + 2);
      pbVar1 = pbVar6;
      pbVar6 = pbVar5 + 2;
      bVar2 = *pbVar1;
      if (bVar2 == 0) {
        pbVar7 = pbVar7 + uVar3;
      }
      else {
        for (; uVar3 != 0; uVar3 = uVar3 - 1) {
          pbVar1 = pbVar7;
          pbVar7 = pbVar7 + 1;
          *pbVar1 = bVar2;
        }
      }
    }
  } while (pbVar7 < pbVar4);
  return (int)pbVar6 - (int)(byte FAR*)param_1;
}

