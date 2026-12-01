#include "ghidra.h"
extern int FN f_12a6_00f2();


void FN x_2391_03c4(int param_1,int param_2,int param_3,int param_4,undefined2 param_5,int *param_6)
{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  
  iVar2 = param_4;
  iVar1 = param_3;
  if (param_3 < param_1) {
    param_3 = param_1;
    param_1 = iVar1;
  }
  if (param_4 < param_2) {
    param_4 = param_2;
    param_2 = iVar2;
  }
  if (param_1 < *param_6) {
    param_1 = *param_6;
  }
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  piVar3 = (int FAR*)param_6;
  if (param_2 < piVar3[1]) {
    param_2 = piVar3[1];
  }
  if (piVar3[2] < param_3) {
    param_3 = piVar3[2];
  }
  if (piVar3[3] < param_4) {
    param_4 = piVar3[3];
  }
  if ((param_1 <= param_3) && (param_2 <= param_4)) {
    f_12a6_00f2(param_1,param_2,param_3,param_4,param_5,piVar3[4]);
  }
  return;
}

