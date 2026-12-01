#include "ghidra.h"
extern int FN f_12a6_0101();


void FN x_2391_0466(int param_1,int param_2,int param_3,int param_4,undefined1 param_5,int *param_6)
{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  byte bVar5;
  int iVar6;
  int *piVar7;
  int iVar8;
  undefined2 uVar9;
  bool bVar10;
  sdword sVar11;
  sdword sVar12;
  byte local_10;
  byte local_f;
  byte local_e;
  
  iVar1 = *param_6;
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  piVar7 = (int FAR*)param_6;
  iVar2 = piVar7[1];
  iVar3 = piVar7[2];
  iVar4 = piVar7[3];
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
  bVar10 = local_f != 0 || local_10 != 0;
  local_e = local_f & local_10;
  while ((bVar5 = local_f, local_e == 0 && (bVar10))) {
    iVar6 = param_1;
    iVar8 = param_2;
    if (local_f == 0) {
      local_f = local_10;
      local_10 = bVar5;
      iVar6 = param_3;
      iVar8 = param_4;
      param_3 = param_1;
      param_4 = param_2;
    }
    param_1 = iVar6;
    if ((local_f & 1) == 0) {
      if ((local_f & 2) == 0) {
        if ((local_f & 4) == 0) {
          param_2 = iVar8;
          if ((local_f & 8) != 0) {
            sVar12 = (sdword)(param_4 - iVar8);
            sVar11 = LXMUL((long)(iVar4 - iVar8),(long)(param_3 - param_1));
            sVar11 = LDIV(sVar11,sVar12);
            param_1 = param_1 + (int)sVar11;
            param_2 = iVar4;
          }
        }
        else {
          sVar12 = (sdword)(param_3 - param_1);
          sVar11 = LXMUL((long)(iVar3 - param_1),(long)(param_4 - iVar8));
          sVar11 = LDIV(sVar11,sVar12);
          param_1 = iVar3;
          param_2 = iVar8 + (int)sVar11;
        }
      }
      else {
        sVar12 = (sdword)(param_4 - iVar8);
        sVar11 = LXMUL((long)(iVar2 - iVar8),(long)(param_3 - param_1));
        sVar11 = LDIV(sVar11,sVar12);
        param_1 = param_1 + (int)sVar11;
        param_2 = iVar2;
      }
    }
    else {
      sVar12 = (sdword)(param_3 - param_1);
      sVar11 = LXMUL((long)(iVar1 - param_1),(long)(param_4 - iVar8));
      sVar11 = LDIV(sVar11,sVar12);
      param_1 = iVar1;
      param_2 = iVar8 + (int)sVar11;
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
    bVar10 = local_f != 0 || local_10 != 0;
    local_e = local_f & local_10;
  }
  if (!bVar10) {
    f_12a6_0101(param_1,param_2,param_3,param_4,param_5,piVar7[4]);
  }
  return;
}

