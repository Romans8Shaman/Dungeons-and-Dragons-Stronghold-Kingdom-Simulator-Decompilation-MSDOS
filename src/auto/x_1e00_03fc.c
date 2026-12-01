#include "ghidra.h"


int FN x_1e00_03fc(byte *param_1,byte *param_2,int param_3)
{
  byte *pbVar1;
  byte bVar2;
  uint uVar3;
  byte NP *pbVar4;
  byte NP *pbVar5;
  byte NP *pbVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar6 = (byte FAR*)param_2 + param_3 + -1;
  pbVar5 = (byte FAR*)param_1;
  do {
    do {
      pbVar4 = pbVar5;
      pbVar5 = pbVar4 + 1;
      bVar2 = *pbVar4;
    } while (bVar2 == 0x80);
    if (bVar2 < 0x80) {
      uVar3 = (uint)(byte)(bVar2 + 1);
      do {
        pbVar1 = pbVar5;
        pbVar5 = pbVar5 + 1;
        if (*pbVar1 != 0) {
          *pbVar6 = *pbVar1;
        }
        pbVar6 = pbVar6 + -1;
        uVar3 = uVar3 - 1;
      } while (uVar3 != 0);
    }
    else {
      uVar3 = (uint)(byte)((bVar2 ^ 0xff) + 2);
      pbVar1 = pbVar5;
      pbVar5 = pbVar4 + 2;
      bVar2 = *pbVar1;
      if (bVar2 == 0) {
        pbVar6 = pbVar6 + -uVar3;
      }
      else {
        for (; uVar3 != 0; uVar3 = uVar3 - 1) {
          pbVar1 = pbVar6;
          pbVar6 = pbVar6 + -1;
          *pbVar1 = bVar2;
        }
      }
    }
  } while ((byte FAR*)param_2 <= pbVar6);
  return (int)pbVar5 - (int)(byte FAR*)param_1;
}

