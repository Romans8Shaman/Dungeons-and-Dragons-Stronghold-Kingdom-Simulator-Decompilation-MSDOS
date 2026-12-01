#include "ghidra.h"
extern s8 FAR g_8ffe;
extern u32 FAR g_908e;
extern s8 FAR g_9096;
extern u16 FAR g_9097;
extern int FN f_0000_26d7();
extern int FN f_1315_007f();
extern int FN f_1315_00a2();


void FN x_3247_0e17(uint param_1)
{
  int *piVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  
  if (g_9096 != '\0') {
    for (uVar7 = 0; uVar7 < g_8ffe; uVar7 = uVar7 + 1) {
      if ((*((uint FAR*)MK_DG(uVar7 * 0x34 + 0x1b)) == param_1) && (*((char FAR*)MK_DG(uVar7 * 0x34 + 0x24)) != '\x02'))
      {
        *((undefined1 FAR*)MK_DG(uVar7 * 0x34 + 0x24)) = 2;
        *((undefined2 FAR*)MK_DG(uVar7 * 0x34 + 6)) = 0;
      }
    }
  }
  uVar8 = (undefined2)((ulong)g_908e >> 0x10);
  iVar6 = (int)g_908e;
  iVar4 = *((int FAR*)MK_DG(iVar6 + param_1 * 0x37 + 8));
  iVar5 = *((int FAR*)MK_DG(iVar6 + param_1 * 0x37 + 10));
  cVar2 = *(char FAR*)((uint)*((byte FAR*)MK_DG(iVar6 + param_1 * 0x37 + 0xd)) * 0x95 + 0x26d6);
  uVar3 = *((undefined1 FAR*)MK_DG(iVar6 + param_1 * 0x37 + 0x1a));
  if (param_1 < g_9097 - 1U) {
    f_0000_26d7(iVar6 + param_1 * 0x37,uVar8,iVar6 + (param_1 + 1) * 0x37,uVar8,
                  ((g_9097 + -1) - param_1) * 0x37);
  }
  if (g_9096 != '\0') {
    for (uVar7 = 0; uVar7 < g_8ffe; uVar7 = uVar7 + 1) {
      if (param_1 < *((uint FAR*)MK_DG(uVar7 * 0x34 + 0x1b))) {
        piVar1 = ((int FAR*)MK_DG(uVar7 * 0x34 + 0x1b));
        *piVar1 = *piVar1 + -1;
        iVar6 = (int)g_908e + *((int FAR*)MK_DG(uVar7 * 0x34 + 0x1b)) * 0x37;
        *((undefined2 FAR*)MK_DG(uVar7 * 0x34 + 0x19)) = (*(u16 FAR*)((u8 FAR*)&g_908e + 2));
        *((int FAR*)MK_DG(uVar7 * 0x34 + 0x17)) = iVar6;
      }
    }
  }
  g_9097 = g_9097 + -1;
  if ((cVar2 == '\0') && ((iVar4 != 0 || (iVar5 != 0)))) {
    f_1315_00a2(iVar4,iVar5,uVar3,0,0);
  }
  f_1315_007f();
  return;
}

