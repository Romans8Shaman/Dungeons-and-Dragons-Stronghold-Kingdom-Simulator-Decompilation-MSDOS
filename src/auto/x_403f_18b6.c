#include "ghidra.h"
extern char FAR g_502a[];
extern int FN f_0000_09cb();


void FN x_403f_18b6(undefined4 param_1)
{
  undefined4 uVar1;
  uint uVar2;
  int NP *piVar3;
  undefined2 NP *puVar4;
  int iVar5;
  undefined2 uVar6;
  byte local_3;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar1 = *(undefined4 FAR*)((uint)*((byte FAR*)MK_DG(iVar5 + 0x1a)) * 4);
  uVar2 = *(byte FAR*)((int)uVar1 + 0x52) + 1;
  if (*((byte FAR*)MK_DG(iVar5 + 0xf)) < uVar2) {
    uVar2 = (uint)*((byte FAR*)MK_DG(iVar5 + 0xf));
  }
  if (0x24 < uVar2) {
    uVar2 = 0x24;
  }
  uVar1 = *(undefined4 FAR*)((uint)*((byte FAR*)MK_DG(iVar5 + 0x1a)) * 4);
  local_3 = *(byte FAR*)((int)uVar1 + 0x2f);
  if (local_3 == 0xff) {
    local_3 = 0;
  }
  for (; (piVar3 = (int FAR*)((uint)local_3 * 0x94 + uVar2 * 4), *piVar3 == 0 && piVar3[1] == 0 &&
         (uVar2 != 0)); uVar2 = uVar2 - 1) {
  }
  puVar4 = (undefined2 FAR*)((uint)local_3 * 0x94 + uVar2 * 4);
  f_0000_09cb((char FAR*)g_502a + 0x15,*puVar4,puVar4[1],0x1e,0
               );
  return;
}

