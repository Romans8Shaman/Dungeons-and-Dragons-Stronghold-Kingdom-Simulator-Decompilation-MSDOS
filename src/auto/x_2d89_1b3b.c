#include "ghidra.h"
extern s8 FAR g_0862;
extern s8 FAR g_0863;
extern char FAR g_240d[];
extern u32 FAR g_8995;
extern u16 FAR g_8999;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern int FN f_12a6_009d();


void FN x_2d89_1b3b(void)
{
  byte bVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  undefined2 uVar9;
  
  if (g_0862 != -1) {
    for (uVar8 = 0xf8; uVar8 < g_8999; uVar8 = uVar8 + 1) {
      uVar9 = (undefined2)((ulong)g_8995 >> 0x10);
      iVar7 = (int)g_8995;
      bVar1 = *((byte FAR*)MK_DG(iVar7 + uVar8 * 9 + 2));
      if (((bVar1 != 0xff) &&
          (uVar4 = *(undefined4 FAR*)((uint)bVar1 << 2), *(char FAR*)((int)uVar4 + 0x3f) == '\0')) &&
         ((*((char FAR*)MK_DG(iVar7 + uVar8 * 9 + 2)) == g_0863 || (g_0863 == -1)))) {
        uVar2 = *((uint FAR*)MK_DG(iVar7 + uVar8 * 9 + 4));
        uVar3 = *((uint FAR*)MK_DG(iVar7 + uVar8 * 9 + 6));
        bVar1 = *((byte FAR*)MK_DG(iVar7 + uVar8 * 9));
        if (((((g_0862 == -2) && (*((byte FAR*)MK_DG(iVar7 + uVar8 * 9 + 1)) < 8)) ||
             (*(char FAR*)((uint)bVar1 * 0x27 + 0x133) == g_0862)) &&
            ((g_9010 <= (int)uVar2 && (uVar2 <= g_9010 + 0x69U)))) &&
           ((g_900e <= (int)uVar3 && (uVar3 <= g_900e + 0x2fU)))) {
          iVar7 = (uVar3 - g_900e) * 3;
          iVar5 = (uVar2 - g_9010) * 2 + 0xc;
          iVar6 = (uint)*(byte FAR*)((uint)bVar1 * 0x27 + 0x11b) * 2 + -1;
          f_12a6_009d(iVar5,iVar5 + iVar6,iVar7 + 9,0x75,0x440,
                              (char FAR*)g_240d + 3);
          f_12a6_009d(iVar5,iVar5 + iVar6,iVar7 + 10,0x75,0x440,
                              (char FAR*)g_240d + 3);
          f_12a6_009d(iVar5,iVar5 + iVar6,iVar7 + 0xb,0x75,0x440,
                              (char FAR*)g_240d + 3);
        }
      }
    }
  }
  return;
}

