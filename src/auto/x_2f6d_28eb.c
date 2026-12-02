#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;


void FN x_2f6d_28eb(uint *param_1,uint *param_2)
{
  uint *puVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  ((uint FAR*)param_2)[1] = 0;
  *param_2 = 0;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  ((uint FAR*)param_1)[1] = 0;
  *param_1 = 0;
  for (iVar4 = 0; iVar4 < (int)(uint)g_8ffe; iVar4 = iVar4 + 1) {
    if ((*((uint FAR*)MK_S0726(iVar4 * 0x34 + 0x2b)) & 0xae4) == 0) {
      if (*((char FAR*)MK_S0726(iVar4 * 0x34 + 0x2f)) == '\0') {
        uVar3 = (uint)*((byte FAR*)MK_S0726(iVar4 * 0x34 + 0x21));
        uVar2 = *param_1;
        *param_1 = *param_1 + uVar3;
        puVar1 = (uint FAR*)param_1 + 1;
        *puVar1 = *puVar1 + (uint)CARRY2(uVar2,uVar3);
      }
      else {
        uVar3 = (uint)*((byte FAR*)MK_S0726(iVar4 * 0x34 + 0x21));
        uVar2 = *param_2;
        *param_2 = *param_2 + uVar3;
        puVar1 = (uint FAR*)param_2 + 1;
        *puVar1 = *puVar1 + (uint)CARRY2(uVar2,uVar3);
      }
    }
  }
  return;
}

