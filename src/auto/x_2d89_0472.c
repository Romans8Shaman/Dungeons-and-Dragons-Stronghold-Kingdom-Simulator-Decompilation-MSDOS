#include "ghidra.h"
extern char FAR g_240d[];
extern u8 FAR g_4b6d;
extern u16 FAR g_8a09;
extern u16 FAR g_900a;
extern u16 FAR g_900c;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12a6_009d();
extern int FN f_2d89_0186();
extern int FN f_2d89_0255();




void FN x_2d89_0472(void)
{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  char local_3;
  
  if (g_4b6d == -1) {
    for (uVar5 = 0; uVar5 < g_9097; uVar5 = uVar5 + 1) {
      uVar6 = (undefined2)((ulong)g_908e >> 0x10);
      iVar3 = (int)g_908e;
      iVar2 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar5 * 0x37)));
      iVar1 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar5 * 0x37 + 2))) + 1;
      if (((((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar5 * 0x37 + 0x18))) != '\0') ||
            (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar3 + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0')) ||
           ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 * 0x128 + g_8a09 + iVar2 * 2 + -0x128))) & 8) != 0)) &&
          ((g_900c <= iVar2 && (iVar2 <= g_900c + 0x22)))) &&
         ((g_900a <= iVar1 && (iVar1 <= g_900a + 0xf)))) {
        iVar3 = (iVar1 - g_900a) * 3 + 7;
        iVar2 = (iVar2 - g_900c) * 2;
        iVar1 = iVar2 + 0xef;
        local_3 = f_2d89_0186(iVar1,iVar3,0x45e,DGSEG);
        uVar6 = (undefined2)((ulong)g_908e >> 0x10);
        iVar4 = (int)g_908e;
        if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 0x18))) == '\0') {
          if ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 0x14))) & 1) == 0) {
            if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 0x33))) & 1) == 0) {
              if (((local_3 != -0x11) && (local_3 != -0x12)) && (local_3 != -0x15)) {
                if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar4 + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0')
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
        f_12a6_009d(iVar1,iVar1,iVar3,local_3,0x45e,DGSEG);
        f_12a6_009d(iVar2 + 0xf0,iVar2 + 0xf0,iVar3,0xec,0x45e,
                            DGSEG);
      }
    }
  }
  else {
    f_2d89_0255();
  }
  return;
}

