#include "ghidra.h"
extern u8 FAR g_0438;
extern u8 FAR g_07a7;
extern char FAR g_240d[];
extern u8 FAR g_7144;
extern u16 FAR g_898e;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_0000_2747();
extern int FN f_12a6_0093();
extern int FN f_12c4_0039();
extern int FN f_12f8_0020();
extern int FN f_12f8_002a();
extern int FN f_1322_0057();
extern int FN f_1337_007a();
extern int FN f_136f_0034();
extern int FN f_136f_004d();
extern int FN f_1379_0043();




void FN x_2f6d_0c2a(void)
{
  uint *puVar1;
  char cVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined1 local_5e [80];
  char local_e;
  char local_d;
  int local_c;
  int local_a;
  uint local_8;
  uint local_6;
  char local_3;
  
  f_12a6_0093(g_8a09,g_8a0b,0,0,0x93,0x3b,0xcfff);
  for (uVar5 = 0; uVar5 < g_9097; uVar5 = uVar5 + 1) {
    uVar7 = (undefined2)((ulong)g_908e >> 0x10);
    iVar4 = (int)g_908e;
    local_8 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 0xd)));
    local_a = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37)));
    local_c = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 2)));
    puVar1 = ((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_8a09 + local_c * 0x128 + local_a * 2)));
    *puVar1 = *puVar1 | 0x1000 << (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(local_8 * 0x95 + 0x26d6))) & 0x1f);
  }
  local_d = '\0';
  local_e = '\0';
  local_3 = f_1322_0057();
  for (uVar5 = 0; uVar5 < g_9097; uVar5 = uVar5 + 1) {
    local_a = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37))));
    uVar7 = (undefined2)((ulong)g_908e >> 0x10);
    iVar4 = (int)g_908e;
    local_c = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 2)));
    local_6 = 0;
    for (iVar6 = 0; iVar6 < 4; iVar6 = iVar6 + 1) {
      local_6 = local_6 | *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_8a09 + local_c * 0x128 + (local_a + iVar6) * 2 +
                                   -4))) & 0x3000;
    }
    if (local_6 == 0x3000) {
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 0x18))) == '\0') {
        if ((g_7144 == '\0') &&
           (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar4 + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0')) {
          f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37))),
                              *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 2))),0xa000);
          uVar3 = 0x195d;
          uVar7 = f_1337_007a(local_5e);
          f_12c4_0039(uVar7,uVar3);
        }
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37 + 0x18))) = 1;
        uVar7 = (undefined2)((ulong)g_908e >> 0x10);
        cVar2 = f_136f_0034(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37))),
                                    *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37 + 2))));
        if (cVar2 != '\0') {
          if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)((int)g_908e + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6))) ==
              '\0') {
            local_d = '\x01';
          }
          else {
            local_e = '\x01';
          }
        }
      }
    }
    else if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 0x18))) != '\0') {
      cVar2 = f_136f_0034(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37))),
                                  *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 2))));
      if (cVar2 != '\0') {
        if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)((int)g_908e + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6))) ==
            '\0') {
          f_12f8_0020(0x26,0);
        }
        else {
          f_12f8_0020(0x24,0);
        }
      }
      *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37 + 0x18))) = 0;
      uVar7 = (undefined2)((ulong)g_908e >> 0x10);
      *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37 + 0x31))) =
           *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37 + 0x32)));
    }
  }
  if ((local_e != '\0') || (local_d != '\0')) {
    if (local_3 == '\0') {
      f_12f8_002a();
      g_07a7 = 0xff;
      f_12f8_0020(0x5a,0);
    }
    else if (local_d == '\0') {
      if (local_e != '\0') {
        f_12f8_0020(0x25,0);
      }
    }
    else {
      f_12f8_0020(0x23,0);
    }
  }
  g_898e = 0x3d;
  if (g_0438 != '\0') {
    f_0000_2747(0x8da,DGSEG,0x3d);
  }
  f_136f_004d();
  return;
}

