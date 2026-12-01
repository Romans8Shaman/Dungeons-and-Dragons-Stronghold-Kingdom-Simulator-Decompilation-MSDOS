#include "ghidra.h"


void FN x_1e00_00aa(byte *param_1,byte *param_2,int param_3,byte param_4,int param_5)
{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte NP *pbVar5;
  byte NP *pbVar6;
  byte NP *pbVar7;
  bool bVar8;
  
  pbVar5 = (byte FAR*)param_1;
  pbVar7 = (byte FAR*)param_2;
  bVar4 = 0x80;
  do {
    bVar2 = 0;
    bVar3 = 1;
    pbVar6 = pbVar5;
    do {
      if ((*pbVar6 & bVar4) != 0) {
        bVar2 = bVar2 | bVar3;
      }
      bVar3 = bVar3 << 1 | (char)bVar3 < '\0';
      pbVar6 = pbVar6 + param_5;
    } while (bVar3 != (byte)('\x01' << (param_4 & 7) | 1U >> 8 - (param_4 & 7)));
    pbVar1 = pbVar7;
    pbVar7 = pbVar7 + 1;
    *pbVar1 = bVar2;
    bVar8 = (bool)(bVar4 & 1);
    bVar4 = bVar4 >> 1 | bVar4 << 7;
    if (bVar8) {
      pbVar5 = pbVar5 + 1;
    }
    param_3 = param_3 + -1;
  } while (param_3 != 0);
  return;
}

