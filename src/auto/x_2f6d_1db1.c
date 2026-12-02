#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern char FAR g_2373[];
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90de;
extern int FN f_1379_0043();
extern int FN f_2f6d_1a2f();
extern int FN f_2f6d_1bfc();


void FN x_2f6d_1db1(int *param_1)
{
  byte *pbVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  uint uVar6;
  uint uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int local_8;
  uint local_6;
  byte local_3;
  
  iVar3 = f_1379_0043(*param_1);
  local_8 = *param_1;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  piVar5 = (int FAR*)param_1;
  cVar2 = func_0x0004f8bc((char FAR*)g_2373 + 6,local_8,piVar5[1]);
  if (cVar2 == '\0') {
    local_6 = 0xfffe;
    while (((int)local_6 < 2 &&
           (cVar2 = func_0x0004f8bc((char FAR*)g_2373 + 6,local_8 + local_6,
                                    piVar5[1]), cVar2 == '\0'))) {
      local_6 = local_6 + 1;
    }
    if ((int)local_6 < 2) {
      local_8 = local_8 + local_6;
    }
  }
  for (uVar7 = 0; (int)uVar7 < 5; uVar7 = uVar7 + 1) {
    uVar6 = 0;
    for (local_6 = 0; local_6 < g_9097; local_6 = local_6 + 1) {
      uVar9 = (undefined2)((ulong)g_908e >> 0x10);
      local_3 = *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x1a)));
      if ((((local_3 != 0xff) &&
           (*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_3 << 2)) + 0x89) == uVar7)) &&
          (iVar4 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 8)))),
          iVar4 == iVar3)) && (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 10))) == piVar5[1])) {
        uVar6 = uVar6 + 1;
      }
    }
    local_3 = ((undefined1 FAR*)&g_90de)[uVar7];
    if (*((byte FAR*)MK_S117a((int)piVar5 + uVar7 + 0xe)) != uVar6) {
      while (((int)uVar6 < (int)(uint)*((byte FAR*)MK_S117a((int)piVar5 + uVar7 + 0xe)) &&
             (cVar2 = f_2f6d_1a2f(&local_6), cVar2 != '\0'))) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x30))) = 0;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 8))) = local_8;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 10))) = piVar5[1];
        pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x33)));
        *pbVar1 = *pbVar1 & 0xfb;
        uVar6 = uVar6 + 1;
      }
      while (((int)uVar6 < (int)(uint)*((byte FAR*)MK_S117a((int)piVar5 + uVar7 + 0xe)) &&
             (cVar2 = f_2f6d_1a2f(&local_6), cVar2 != '\0'))) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x30))) = 0;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 8))) = local_8;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 10))) = piVar5[1];
        uVar6 = uVar6 + 1;
      }
      while (((int)uVar6 < (int)(uint)*((byte FAR*)MK_S117a((int)piVar5 + uVar7 + 0xe)) &&
             (cVar2 = f_2f6d_1a2f(&local_6), cVar2 != '\0'))) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x30))) = 0;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 8))) = local_8;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 10))) = piVar5[1];
        uVar6 = uVar6 + 1;
      }
      while (((int)uVar6 < (int)(uint)*((byte FAR*)MK_S117a((int)piVar5 + uVar7 + 0xe)) &&
             (cVar2 = f_2f6d_1a2f(&local_6), cVar2 != '\0'))) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x30))) = 0;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 8))) = local_8;
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 10))) = piVar5[1];
        uVar6 = uVar6 + 1;
      }
      while (((int)(uint)*((byte FAR*)MK_S117a((int)piVar5 + uVar7 + 0xe)) < (int)uVar6 &&
             (cVar2 = f_2f6d_1bfc(&local_6), cVar2 != '\0'))) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 0x30))) = 0;
        uVar9 = (undefined2)((ulong)g_908e >> 0x10);
        *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 8))) =
             *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 4)));
        uVar9 = (undefined2)((ulong)g_908e >> 0x10);
        *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 10))) =
             *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_6 * 0x37 + 6)));
        uVar6 = uVar6 - 1;
      }
    }
  }
  return;
}

