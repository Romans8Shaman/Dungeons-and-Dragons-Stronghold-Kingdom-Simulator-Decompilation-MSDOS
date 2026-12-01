#include "ghidra.h"
extern int FN f_0000_0938();
extern int FN f_0000_09c4();
extern int FN f_12a6_0101();


void FN x_2391_0466(int param_1,int param_2,int param_3,int param_4,undefined1 param_5,int *param_6)
{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  byte bVar5;
  undefined2 uVar6;
  int iVar7;
  int *piVar8;
  int iVar9;
  undefined2 uVar10;
  bool bVar11;
  byte local_10;
  byte local_f;
  byte local_e;
  
  iVar1 = *param_6;
  uVar10 = (undefined2)((ulong)param_6 >> 0x10);
  piVar8 = (int FAR*)param_6;
  iVar2 = piVar8[1];
  iVar3 = piVar8[2];
  iVar4 = piVar8[3];
  local_f = param_1 < iVar1;
  if (iVar3 < param_1) {
    local_f = local_f + 4;
  }
  if (param_2 < iVar2) {
    local_f = local_f + 2;
  }
  if (iVar4 < param_2) {
    local_f = local_f + 8;
  }
  local_10 = param_3 < iVar1;
  if (iVar3 < param_3) {
    local_10 = local_10 + 4;
  }
  if (param_4 < iVar2) {
    local_10 = local_10 + 2;
  }
  if (iVar4 < param_4) {
    local_10 = local_10 + 8;
  }
  bVar11 = local_f != 0 || local_10 != 0;
  local_e = local_f & local_10;
  while ((bVar5 = local_f, local_e == 0 && (bVar11))) {
    iVar7 = param_1;
    iVar9 = param_2;
    if (local_f == 0) {
      local_f = local_10;
      local_10 = bVar5;
      iVar7 = param_3;
      iVar9 = param_4;
      param_3 = param_1;
      param_4 = param_2;
    }
    param_1 = iVar7;
    if ((local_f & 1) == 0) {
      if ((local_f & 2) == 0) {
        if ((local_f & 4) == 0) {
          param_2 = iVar9;
          if ((local_f & 8) != 0) {
            iVar7 = iVar4 - iVar9 >> 0xf;
            uVar6 = f_0000_0938(param_4 - iVar9,param_4 - iVar9 >> 0xf);
            iVar7 = f_0000_09c4(0x1000,uVar6,iVar7);
            param_1 = param_1 + iVar7;
            param_2 = iVar4;
          }
        }
        else {
          iVar7 = iVar3 - param_1 >> 0xf;
          uVar6 = f_0000_0938(param_3 - param_1,param_3 - param_1 >> 0xf);
          iVar7 = f_0000_09c4(0x1000,uVar6,iVar7);
          param_1 = iVar3;
          param_2 = iVar9 + iVar7;
        }
      }
      else {
        iVar7 = iVar2 - iVar9 >> 0xf;
        uVar6 = f_0000_0938(param_4 - iVar9,param_4 - iVar9 >> 0xf);
        iVar7 = f_0000_09c4(0x1000,uVar6,iVar7);
        param_1 = param_1 + iVar7;
        param_2 = iVar2;
      }
    }
    else {
      iVar7 = iVar1 - param_1 >> 0xf;
      uVar6 = f_0000_0938(param_3 - param_1,param_3 - param_1 >> 0xf);
      iVar7 = f_0000_09c4(0x1000,uVar6,iVar7);
      param_1 = iVar1;
      param_2 = iVar9 + iVar7;
    }
    local_f = param_1 < iVar1;
    if (iVar3 < param_1) {
      local_f = local_f + 4;
    }
    if (param_2 < iVar2) {
      local_f = local_f + 2;
    }
    if (iVar4 < param_2) {
      local_f = local_f + 8;
    }
    bVar11 = local_f != 0 || local_10 != 0;
    local_e = local_f & local_10;
  }
  if (!bVar11) {
    f_12a6_0101(param_1,param_2,param_3,param_4,param_5,piVar8[4]);
  }
  return;
}

