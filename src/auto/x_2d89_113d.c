#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern s8 FAR g_0438;
extern char FAR g_240d[];
extern u16 FAR g_8a09;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12a6_009d();
extern int FN f_2d89_0186();
extern int FN f_2d89_1045();




void FN x_2d89_113d(void)
{
  uint uVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  undefined2 uVar9;
  int local_c;
  char local_3;
  
  for (uVar8 = 0; uVar8 < g_9097; uVar8 = uVar8 + 1) {
    uVar9 = (undefined2)((ulong)g_908e >> 0x10);
    iVar6 = (int)g_908e;
    uVar1 = *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar8 * 0x37)));
    uVar3 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar8 * 0x37 + 2))) + 1;
    if (((((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar6 + uVar8 * 0x37 + 0x18))) != '\0') ||
          (*((char FAR*)MK_S095d(local_c * 0x95 + 0x26d6)) == '\0')) || (g_0438 != '\0')) ||
        ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(uVar3 * 0x128 + g_8a09 + uVar1 * 2 + -0x128))) & 8) != 0)) &&
       (((cVar2 = f_2d89_1045(uVar8), cVar2 != '\0' && (g_9010 <= (int)uVar1)) &&
        ((uVar1 <= g_9010 + 0x69U &&
         ((g_900e <= (int)uVar3 && (uVar3 <= g_900e + 0x2fU)))))))) {
      iVar5 = (uVar3 - g_900e) * 3 + 7;
      iVar4 = (uVar1 - g_9010) * 2;
      iVar6 = iVar4 + 0xd;
      iVar4 = iVar4 + 0xc;
      local_3 = f_2d89_0186(iVar4,iVar5,0x440,DGSEG);
      uVar9 = (undefined2)((ulong)g_908e >> 0x10);
      iVar7 = (int)g_908e;
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x18))) == '\0') {
        if ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x14))) & 1) == 0) {
          if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x33))) & 1) == 0) {
            if (((local_3 != -0x11) && (local_3 != -0x12)) && (local_3 != -0x15)) {
              if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar7 + uVar8 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0') {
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
      f_12a6_009d(iVar4,iVar4,iVar5,local_3,0x440,DGSEG);
      f_12a6_009d(iVar6,iVar6,iVar5,0xec,0x440,DGSEG);
    }
  }
  return;
}

