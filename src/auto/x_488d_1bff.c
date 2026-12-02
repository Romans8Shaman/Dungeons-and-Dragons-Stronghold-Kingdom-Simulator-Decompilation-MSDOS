#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern char FAR g_240d[];
extern char FAR g_5841[];
extern char FAR g_5879[];
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12c4_0039();
extern int FN f_1322_007a();
extern int FN f_1337_004d();
extern int FN f_1337_005c();
extern int FN f_13f1_0025();
extern int FN f_456d_3200();


void FN x_488d_1bff(int param_1)
{
  uint *puVar1;
  bool bVar2;
  byte bVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar8 = (undefined2)((ulong)g_908e >> 0x10);
  if ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x14))) & 1) != 0) {
    iVar5 = f_456d_3200(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37))));
    uVar9 = (undefined2)((ulong)g_908e >> 0x10);
    iVar6 = (int)g_908e;
    uVar8 = *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + param_1 * 0x37 + 2)));
    if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + param_1 * 0x37 + 0x18))) == '\0') {
      bVar2 = false;
      for (uVar7 = 0; uVar7 < g_9097; uVar7 = uVar7 + 1) {
        if (((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar6 + uVar7 * 0x37 + 0xd) * 0x95 + 0x2712))) & 1) != 0) &&
           (5 < *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar7 * 0x37 + 0xf))))) {
          bVar2 = true;
          break;
        }
      }
      if (!bVar2) {
        for (iVar6 = 0; iVar6 < 4; iVar6 = iVar6 + 1) {
          bVar3 = f_13f1_0025((void FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + iVar6 + -2)));
          if ((*((uint FAR*)MK_S095d((uint)bVar3 * 0x27 + 0x121)) & 0x100) != 0) {
            bVar2 = true;
            break;
          }
        }
      }
      if (bVar2) {
        puVar1 = ((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x14)));
        *puVar1 = *puVar1 & 0xfffe;
        uVar8 = (undefined2)((ulong)g_908e >> 0x10);
        uVar8 = f_456d_3200(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37))),
                              *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 2))),0xa000);
        iVar5 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0xd))) * 0x95;
        uVar9 = 0x195d;
        uVar8 = f_1337_004d((char FAR*)g_5841,
                                    DGSEG,
                                    *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + 0x26fa))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + 0x26fc))),
                                    uVar8);
        f_12c4_0039((void FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(uVar8)));
        return;
      }
    }
    cVar4 = f_1337_005c(0x28);
    if (cVar4 == '\0') {
      uVar7 = 0;
      while( true ) {
        iVar5 = (int)g_908e;
        uVar8 = (undefined2)((ulong)g_908e >> 0x10);
        if ((g_9097 <= uVar7) ||
           ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar5 + uVar7 * 0x37 + 0xd) * 0x95 + 0x2714))) & 4) != 0))
        break;
        uVar7 = uVar7 + 1;
      }
      if (uVar7 < g_9097) {
        uVar8 = f_456d_3200(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + param_1 * 0x37))),
                              *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + param_1 * 0x37 + 2))),0xa000);
        iVar5 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0xd))) * 0x95;
        uVar9 = 0x195d;
        uVar8 = f_1337_004d((char FAR*)g_5879,
                                    DGSEG,
                                    *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + 0x26fa))),*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + 0x26fc))),
                                    uVar8);
        f_12c4_0039((void FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(uVar8)));
        uVar8 = (undefined2)((ulong)g_908e >> 0x10);
        f_1322_007a(param_1,CONCAT11((char)(uVar7 * 0x37 >> 8),
                                             *(undefined1 FAR*)
                                              ((int)g_908e + uVar7 * 0x37 + 0xd)),
                            CONCAT11((char)(uVar7 * 0x37 >> 8),
                                     *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 0x1a)))));
      }
    }
  }
  return;
}

