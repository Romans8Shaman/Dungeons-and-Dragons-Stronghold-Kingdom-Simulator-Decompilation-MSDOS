#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern int FN f_12ce_0020();


undefined2 FN x_3247_1d87(byte param_1)
{
  int NP *piVar1;
  undefined2 uVar2;
  int iVar3;
  int NP *piVar4;
  int iVar5;
  undefined4 local_12;
  int local_6;
  int local_4;
  
  piVar1 = ((int FAR*)MK_S0726((uint)param_1 * 0x34));
  local_12 = (int FAR*)CONCAT22(0x1726,piVar1);
  if ((((piVar1[1] < 0x14) || (*(char FAR*)((int)piVar1 + 0x25) == '\x01')) && (*local_12 < 0xd3)) &&
     (-1 < *local_12)) {
    piVar4 = (int FAR*)(*(int FAR*)((int)piVar1 + 0x13) + (uint)*(byte FAR*)(piVar1 + 9) * 4);
    iVar3 = piVar4[1];
    iVar5 = *piVar4;
    local_4 = piVar1[1] >> 1;
    if (local_4 < 0) {
      local_4 = 0;
    }
    if (8 < local_4) {
      local_4 = 8;
    }
    local_6 = *piVar1 - *((int FAR*)MK_S0726(iVar5 + 0x17)) >> 1;
    iVar3 = *piVar1 + *((int FAR*)MK_S0726(iVar5 + 0x17)) >> 1;
    if (local_6 < 0) {
      local_6 = 0;
    }
    if (iVar3 < 0) {
      iVar3 = 0;
    }
    if (0x68 < local_6) {
      local_6 = 0x68;
    }
    if (0x68 < iVar3) {
      iVar3 = 0x68;
    }
    if (iVar3 < local_6) {
      f_12ce_0020(0x25);
    }
    if (*(char FAR*)((int)piVar1 + 0x11) == '\0') {
      for (iVar5 = local_6; iVar5 <= iVar3; iVar5 = iVar5 + 1) {
        if (param_1 + 1 != (uint)*((byte FAR*)MK_S0726(local_4 * 0x69 + iVar5 + 0x8fa))) {
          return 0;
        }
      }
      for (; local_6 <= iVar3; local_6 = local_6 + 1) {
        if (param_1 + 1 != (uint)*((byte FAR*)MK_S0726(local_4 * 0x69 + local_6 + 0x963))) {
          return 0;
        }
      }
    }
    else {
      for (iVar5 = local_6; iVar5 <= iVar3; iVar5 = iVar5 + 1) {
        if (param_1 + 1 != (uint)*((byte FAR*)MK_S0726(local_4 * 0x69 + iVar5 + 0x4e0))) {
          return 0;
        }
      }
      for (; local_6 <= iVar3; local_6 = local_6 + 1) {
        if (param_1 + 1 != (uint)*((byte FAR*)MK_S0726(local_4 * 0x69 + local_6 + 0x549))) {
          return 0;
        }
      }
    }
    uVar2 = 1;
  }
  else {
    uVar2 = CONCAT11((char)((uint)piVar1 >> 8),1);
  }
  return uVar2;
}

