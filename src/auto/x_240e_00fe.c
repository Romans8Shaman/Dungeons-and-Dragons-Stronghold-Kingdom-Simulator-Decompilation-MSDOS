#include "ghidra.h"
extern char FAR g_2240[];
extern int FN f_0000_261e();


void FN x_240e_00fe(uint param_1,uint param_2,uint *param_3)
{
  uint uVar1;
  int iVar2;
  uint *puVar3;
  uint uVar4;
  undefined2 uVar5;
  int local_12;
  uint local_e;
  uint local_c;
  uint local_a;
  uint local_8;
  uint local_6;
  uint local_4;
  
  if (*param_3 < param_1) {
    local_4 = param_1;
  }
  else {
    local_4 = *param_3;
  }
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (uint FAR*)param_3;
  if (puVar3[1] < param_2) {
    local_6 = param_2;
  }
  else {
    local_6 = puVar3[1];
  }
  if (param_1 + 0x10 < puVar3[2]) {
    local_8 = param_1 + 0x10;
  }
  else {
    local_8 = puVar3[2];
  }
  if (param_2 + 0x10 < puVar3[3]) {
    local_a = param_2 + 0x10;
  }
  else {
    local_a = puVar3[3];
  }
  if (((int)local_4 <= (int)local_8) && ((int)local_6 <= (int)local_a)) {
    local_12 = local_4 + local_6 * 0x140;
    uVar1 = puVar3[4];
    iVar2 = ((local_6 - param_2) * 0x11 + local_4) - param_1;
    local_c = (local_8 - local_4) + 1;
    local_e = (local_a - local_6) + 1;
    if (0x11 < local_c) {
      local_c = 0x11;
    }
    if (0x11 < local_e) {
      local_e = 0x11;
    }
    for (uVar4 = 0; uVar4 < local_e; uVar4 = uVar4 + 1) {
      f_0000_261e(iVar2,(char FAR*)g_2240 + 10,local_12,uVar1,local_c);
      local_12 = local_12 + 0x140;
      iVar2 = iVar2 + 0x11;
    }
  }
  return;
}

