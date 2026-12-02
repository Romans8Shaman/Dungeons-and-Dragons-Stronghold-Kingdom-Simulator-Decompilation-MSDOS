#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u8 FAR g_0438;
extern char FAR g_240d[];
extern u16 FAR g_8a09;
extern u16 FAR g_900a;
extern u16 FAR g_900c;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12a6_009d();
extern int FN f_2d89_0186();
extern int FN f_2d89_1045();




void FN x_2d89_0255(void)
{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  undefined2 uVar7;
  int local_c;
  char local_3;
  
  for (uVar6 = 0; uVar6 < g_9097; uVar6 = uVar6 + 1) {
    uVar7 = (undefined2)((ulong)g_908e >> 0x10);
    iVar4 = (int)g_908e;
    iVar3 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar6 * 0x37)));
    iVar2 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar6 * 0x37 + 2))) + 1;
    if (((((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar6 * 0x37 + 0x18))) != '\0') ||
          (*((char FAR*)MK_S095d(local_c * 0x95 + 0x26d6)) == '\0')) || (g_0438 != '\0')) ||
        ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 * 0x128 + g_8a09 + iVar3 * 2 + -0x128))) & 8) != 0)) &&
       (((cVar1 = f_2d89_1045(uVar6), cVar1 != '\0' && (g_900c <= iVar3)) &&
        ((iVar3 <= g_900c + 0x22 &&
         ((g_900a <= iVar2 && (iVar2 <= g_900a + 0xf)))))))) {
      iVar4 = (iVar2 - g_900a) * 3 + 7;
      iVar3 = (iVar3 - g_900c) * 2;
      iVar2 = iVar3 + 0xef;
      local_3 = f_2d89_0186(iVar2,iVar4,0x45e,DGSEG);
      uVar7 = (undefined2)((ulong)g_908e >> 0x10);
      iVar5 = (int)g_908e;
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0x18))) == '\0') {
        if ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0x14))) & 1) == 0) {
          if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + uVar6 * 0x37 + 0x33))) & 1) == 0) {
            if (((local_3 != -0x11) && (local_3 != -0x12)) && (local_3 != -0x15)) {
              if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar5 + uVar6 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0') {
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
      f_12a6_009d(iVar2,iVar2,iVar4,local_3,0x45e,DGSEG);
      f_12a6_009d(iVar3 + 0xf0,iVar3 + 0xf0,iVar4,0xec,0x45e,
                          DGSEG);
    }
  }
  return;
}

