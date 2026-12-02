/* sks: ret=void near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern s8 FAR g_0438;
extern s8 FAR g_0862;
extern char FAR g_240d[];
extern u16 FAR g_8a09;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern s8 FAR g_90e6;
extern int FN f_12a6_009d();
extern int FN f_1356_0034();




void FN x_2d89_135d(void)
{
  uint uVar1;
  uint uVar2;
  int iVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  byte local_3;
  
  if (g_0862 == -1) {
    bVar4 = f_1356_0034();
    for (local_3 = 0; local_3 < g_90e6; local_3 = local_3 + 1) {
      if (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_3 << 2) + 0x3d) != '\0') {
        uVar1 = *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_3 << 2) + 0x39);
        uVar2 = *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_3 << 2) + 0x3b);
        if ((((*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_3 << 2) + 0x3f) == '\0') ||
             (g_0438 != '\0')) ||
            ((*(uint FAR*)((int)g_8a09 + uVar2 * 0x128 + uVar1 * 2) & 8) != 0)) &&
           (((g_9010 <= (int)uVar1 && (uVar1 <= g_9010 + 0x69U)) &&
            ((g_900e <= (int)uVar2 && (uVar2 <= g_900e + 0x2fU)))))) {
          iVar3 = (uVar2 - g_900e) * 3;
          iVar5 = (uVar1 - g_9010) * 2;
          iVar6 = iVar5 + 10;
          if (bVar4 == local_3) {
            f_12a6_009d(iVar5 + 8,iVar5 + 0xf,iVar3 + 9,0x75,0x440,
                                DGSEG);
            f_12a6_009d(iVar5 + 8,iVar5 + 0xf,iVar3 + 10,0x75,0x440,
                                DGSEG);
            f_12a6_009d(iVar5 + 8,iVar5 + 0xf,iVar3 + 0xb,0x75,0x440,
                                DGSEG);
          }
          else {
            f_12a6_009d(iVar6,iVar5 + 0xd,iVar3 + 9,0x75,0x440,
                                DGSEG);
            f_12a6_009d(iVar6,iVar5 + 0xd,iVar3 + 10,0x75,0x440,
                                DGSEG);
            f_12a6_009d(iVar6,iVar5 + 0xd,iVar3 + 0xb,0x75,0x440,
                                DGSEG);
          }
        }
      }
    }
  }
  return;
}

