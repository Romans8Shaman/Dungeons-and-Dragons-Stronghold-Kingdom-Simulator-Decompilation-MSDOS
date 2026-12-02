#include "ghidra.h"
extern int FN f_0000_2666();


void FN x_73f0_1753(undefined1 param_1,int *param_2)
{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int NP *piVar6;
  undefined2 uVar7;
  int local_4;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  piVar5 = (int FAR*)param_2;
  piVar6 = (int FAR*)(*((int FAR*)MK_DG((int)piVar5 + 0x13)) + (uint)*((byte FAR*)MK_DG(piVar5 + 9)) * 4);
  iVar1 = piVar6[1];
  iVar2 = *piVar6;
  iVar3 = piVar5[1] >> 1;
  if (iVar3 < 0) {
    iVar3 = 0;
  }
  if (7 < iVar3) {
    iVar3 = 7;
  }
  iVar4 = *param_2 - *((int FAR*)MK_DG(iVar2 + 0x17)) >> 1;
  local_4 = *param_2 + *((int FAR*)MK_DG(iVar2 + 0x17)) >> 1;
  if (iVar4 < 0) {
    iVar4 = 0;
  }
  if (local_4 < 0) {
    local_4 = 0;
  }
  if (0x68 < iVar4) {
    iVar4 = 0x68;
  }
  if (0x68 < local_4) {
    local_4 = 0x68;
  }
  if (*((char FAR*)MK_DG((int)piVar5 + 0x11)) == '\0') {
    f_0000_2666(iVar3 * 0x69 + iVar4 + 0x8fa,0x1726,param_1,(local_4 - iVar4) + 1);
    f_0000_2666(iVar3 * 0x69 + iVar4 + 0x963,0x1726,param_1,(local_4 - iVar4) + 1);
  }
  else {
    f_0000_2666(iVar3 * 0x69 + iVar4 + 0x4e0,0x1726,param_1,(local_4 - iVar4) + 1);
    f_0000_2666(iVar3 * 0x69 + iVar4 + 0x549,0x1726,param_1,(local_4 - iVar4) + 1);
    f_0000_2666(iVar3 * 0x69 + iVar4 + 0x5b2,0x1726,param_1,(local_4 - iVar4) + 1);
  }
  return;
}

