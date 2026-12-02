#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern int FN f_12ce_0020();


int FN x_73f0_06dc(int *param_1)
{
  int iVar1;
  int iVar2;
  int iVar3;
  byte bVar5;
  uint uVar4;
  int *piVar6;
  int NP *piVar7;
  undefined2 uVar8;
  int local_6;
  int local_4;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  piVar6 = (int FAR*)param_1;
  piVar7 = (int FAR*)(*((int FAR*)MK_S0726((int)piVar6 + 0x13)) + (uint)*((byte FAR*)MK_S0726(piVar6 + 9)) * 4);
  iVar3 = piVar7[1];
  iVar1 = *piVar7;
  iVar2 = piVar6[1] >> 1;
  if (iVar2 < 0) {
    iVar2 = 0;
  }
  if (7 < iVar2) {
    iVar2 = 7;
  }
  local_4 = *param_1 - *((int FAR*)MK_S0726(iVar1 + 0x17)) >> 1;
  local_6 = *param_1 + *((int FAR*)MK_S0726(iVar1 + 0x17)) >> 1;
  if (local_4 < 0) {
    local_4 = 0;
  }
  if (local_6 < 0) {
    local_6 = 0;
  }
  if (0x68 < local_4) {
    local_4 = 0x68;
  }
  if (0x68 < local_6) {
    local_6 = 0x68;
  }
  if (local_6 < local_4) {
    f_12ce_0020(0x1e);
  }
  uVar4 = (uint)*((byte FAR*)MK_S0726((int)piVar6 + 0x11));
  if (uVar4 == 0) {
    iVar3 = 0;
    for (; bVar5 = (byte)((uint)iVar3 >> 8), local_4 <= local_6; local_4 = local_4 + 1) {
      if (*((char FAR*)MK_S0726(iVar2 * 0x69 + local_4 + 0x8fa)) != '\0') {
        return CONCAT11((char)((uint)(iVar2 * 0x69) >> 8),1);
      }
      iVar3 = iVar2 * 0x69;
      if (*((char FAR*)MK_S0726(iVar3 + local_4 + 0x963)) != '\0') {
        return CONCAT11((char)((uint)iVar3 >> 8),1);
      }
    }
  }
  else {
    for (; bVar5 = (byte)(uVar4 >> 8), local_4 <= local_6; local_4 = local_4 + 1) {
      if (*((char FAR*)MK_S0726(iVar2 * 0x69 + local_4 + 0x4e0)) != '\0') {
        return CONCAT11((char)((uint)(iVar2 * 0x69) >> 8),1);
      }
      if (*((char FAR*)MK_S0726(iVar2 * 0x69 + local_4 + 0x549)) != '\0') {
        return CONCAT11((char)((uint)(iVar2 * 0x69) >> 8),1);
      }
      uVar4 = iVar2 * 0x69;
      if (*((char FAR*)MK_S0726(uVar4 + local_4 + 0x5b2)) != '\0') {
        return CONCAT11((char)(uVar4 >> 8),1);
      }
    }
  }
  return (uint)bVar5 << 8;
}

