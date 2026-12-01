#include "ghidra.h"
extern s8 FAR g_0438;
extern char FAR g_240d[];
extern s8 FAR g_4b6d;
extern u16 FAR g_8a09;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12a6_009d();
extern int FN f_2d89_0186();
extern int FN f_2d89_113d();




void FN x_2d89_0e03(void)
{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  char local_3;
  
  if (g_4b6d == -1) {
    for (uVar7 = 0; uVar7 < g_9097; uVar7 = uVar7 + 1) {
      uVar8 = (undefined2)((ulong)g_908e >> 0x10);
      iVar5 = (int)g_908e;
      uVar1 = *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar7 * 0x37)));
      uVar2 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar7 * 0x37 + 2))) + 1;
      if (((((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar7 * 0x37 + 0x18))) != '\0') ||
            (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar5 + uVar7 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0')) ||
           (g_0438 != '\0')) ||
          ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(uVar2 * 0x128 + g_8a09 + uVar1 * 2 + -0x128))) & 8) != 0)) &&
         (((g_9010 <= (int)uVar1 && (uVar1 <= g_9010 + 0x69U)) &&
          ((g_900e <= (int)uVar2 && (uVar2 <= g_900e + 0x2fU)))))) {
        iVar4 = (uVar2 - g_900e) * 3 + 7;
        iVar3 = (uVar1 - g_9010) * 2;
        iVar5 = iVar3 + 0xd;
        iVar3 = iVar3 + 0xc;
        local_3 = f_2d89_0186(iVar3,iVar4,0x440,DGSEG);
        uVar8 = (undefined2)((ulong)g_908e >> 0x10);
        iVar6 = (int)g_908e;
        if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar7 * 0x37 + 0x18))) == '\0') {
          if ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar7 * 0x37 + 0x14))) & 1) == 0) {
            if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar7 * 0x37 + 0x33))) & 1) == 0) {
              if (((local_3 != -0x11) && (local_3 != -0x12)) && (local_3 != -0x15)) {
                if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar6 + uVar7 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0')
                {
                  local_3 = -1;
                }
                else {
                  local_3 = -0x16;
                }
              }
            }
            else {
              local_3 = -0x12;
            }
          }
          else {
            local_3 = -0x15;
          }
        }
        else {
          local_3 = -0x11;
        }
        f_12a6_009d(iVar3,iVar3,iVar4,local_3,0x440,DGSEG);
        f_12a6_009d(iVar5,iVar5,iVar4,0xec,0x440,DGSEG);
      }
    }
  }
  else {
    f_2d89_113d();
  }
  return;
}

