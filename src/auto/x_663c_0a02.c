#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern char FAR g_216e[];
extern u16 FAR g_8991;
extern u16 FAR g_8993;
extern int FN f_663c_0904();


void FN x_663c_0a02(byte param_1,uint param_2,int param_3)
{
  uint *puVar1;
  int *piVar2;
  uint uVar3;
  char NP *pcVar4;
  undefined4 uVar5;
  uint uVar6;
  char NP *pcVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  bool bVar11;
  
  uVar10 = (undefined2)((ulong)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) >> 0x10);
  iVar8 = (int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
  iVar9 = *((int FAR*)MK_S117a(iVar8 + 0x58));
  if ((iVar9 < param_3) || ((iVar9 == param_3 && (*((uint FAR*)MK_S117a(iVar8 + 0x56)) < param_2)))) {
    uVar10 = (undefined2)((ulong)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) >> 0x10);
    iVar9 = (int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
    uVar6 = *((uint FAR*)MK_FP((u16)((u32)(uVar5)>>16),(u16)(iVar9 + 0x56)));
    uVar3 = param_2 - uVar6;
    pcVar4 = ((char FAR*)MK_FP((u16)((u32)(uVar5)>>16),(u16)((param_3 - *(int *)(iVar9 + 0x58)) - (uint)(param_2 < uVar6))));
    pcVar7 = (char FAR*)g_216e + 0xc;
    uVar5 = *((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
    uVar10 = (undefined2)((ulong)uVar5 >> 0x10);
    iVar9 = (int)uVar5;
    *((undefined2 FAR*)MK_FP((u16)((u32)(uVar5)>>16),(u16)(iVar9 + 0x58))) = 0;
    *((undefined2 FAR*)MK_FP((u16)((u32)(uVar5)>>16),(u16)(iVar9 + 0x56))) = 0;
    uVar6 = f_663c_0904(CONCAT11((char)(((uint)param_1 << 2) >> 8),param_1));
    if (((int)pcVar4 < (int)pcVar7) || ((pcVar4 == pcVar7 && (uVar3 < uVar6)))) {
      bVar11 = g_8991 < uVar3;
      g_8991 = g_8991 - uVar3;
      g_8993 = (g_8993 - (int)pcVar4) - (uint)bVar11;
    }
    else {
      bVar11 = g_8991 < uVar6;
      g_8991 = g_8991 - uVar6;
      g_8993 = (g_8993 - (int)pcVar7) - (uint)bVar11;
    }
  }
  else {
    uVar10 = (undefined2)((ulong)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) >> 0x10);
    iVar9 = (int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
    puVar1 = ((uint FAR*)MK_FP((u16)((u32)(uVar5)>>16),(u16)(iVar9 + 0x56)));
    uVar3 = *puVar1;
    *puVar1 = *puVar1 - param_2;
    piVar2 = ((int FAR*)MK_FP((u16)((u32)(uVar5)>>16),(u16)(iVar9 + 0x58)));
    *piVar2 = (*piVar2 - param_3) - (uint)(uVar3 < param_2);
  }
  return;
}

