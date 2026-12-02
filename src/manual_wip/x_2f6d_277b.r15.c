/* sks: ret=void near=0 */
#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_136f_0034();


void FN x_2f6d_277b(uint *param_1,uint *param_2)
{
  uint *puVar1;
  uint uVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  ((uint FAR*)param_2)[1] = 0;
  *param_2 = 0;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  ((uint FAR*)param_1)[1] = 0;
  *param_1 = 0;
  for (uVar6 = 0; uVar6 < g_9097; uVar6 = uVar6 + 1) {
    uVar9 = (undefined2)((ulong)g_908e >> 0x10);
    cVar3 = f_136f_0034(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar6 * 0x37))),
                                *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar6 * 0x37 + 2))));
    if (cVar3 != '\0') {
      uVar9 = (undefined2)((ulong)g_908e >> 0x10);
      iVar5 = (int)g_908e;
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar5 + uVar6 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0') {
        uVar4 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0xe))) *
                (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0xf))) *
                (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0xf)));
        uVar2 = *param_1;
        *param_1 = *param_1 + uVar4;
        puVar1 = (uint FAR*)param_1 + 1;
        *puVar1 = *puVar1 + ((int)uVar4 >> 0xf) + (uint)CARRY2(uVar2,uVar4);
      }
      else {
        uVar4 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0xe))) *
                (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0xf))) *
                (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0xf)));
        uVar2 = *param_2;
        *param_2 = *param_2 + uVar4;
        puVar1 = (uint FAR*)param_2 + 1;
        *puVar1 = *puVar1 + ((int)uVar4 >> 0xf) + (uint)CARRY2(uVar2,uVar4);
      }
    }
  }
  return;
}

