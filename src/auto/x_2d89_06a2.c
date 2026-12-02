#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_0438;
extern char FAR g_240d[];
extern u16 FAR g_8a09;
extern u16 FAR g_900a;
extern u16 FAR g_900c;
extern u8 FAR g_90e6;
extern int FN f_12a6_009d();
extern int FN f_1356_0034();




void FN x_2d89_06a2(void)
{
  int iVar1;
  byte bVar2;
  int iVar3;
  int iVar4;
  byte local_3;
  
  bVar2 = f_1356_0034();
  for (local_3 = 0; local_3 < g_90e6; local_3 = local_3 + 1) {
    if (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_3 << 2)) + 0x3d) != '\0') {
      iVar3 = *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_3 << 2)) + 0x39);
      iVar1 = *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_3 << 2)) + 0x3b);
      if ((((*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_3 << 2)) + 0x3f) == '\0') ||
           (g_0438 != '\0')) ||
          ((*((uint FAR*)MK_S117a((int)g_8a09 + iVar1 * 0x128 + iVar3 * 2)) & 8) != 0)) &&
         (((g_900c <= iVar3 && (iVar3 <= g_900c + 0x22)) &&
          ((g_900a <= iVar1 + 1 && (iVar1 <= g_900a + 0xf)))))) {
        iVar1 = (iVar1 - g_900a) * 3;
        iVar3 = (iVar3 - g_900c) * 2;
        iVar4 = iVar3 + 0xed;
        if (bVar2 == local_3) {
          f_12a6_009d(iVar3 + 0xeb,iVar3 + 0xf2,iVar1 + 9,0x75,0x45e,
                              DGSEG);
          f_12a6_009d(iVar3 + 0xeb,iVar3 + 0xf2,iVar1 + 10,0x75,0x45e,
                              DGSEG);
          f_12a6_009d(iVar3 + 0xeb,iVar3 + 0xf2,iVar1 + 0xb,0x75,0x45e,
                              DGSEG);
        }
        else {
          f_12a6_009d(iVar4,iVar3 + 0xf0,iVar1 + 9,0x75,0x45e,
                              DGSEG);
          f_12a6_009d(iVar4,iVar3 + 0xf0,iVar1 + 10,0x75,0x45e,
                              DGSEG);
          f_12a6_009d(iVar4,iVar3 + 0xf0,iVar1 + 0xb,0x75,0x45e,
                              DGSEG);
        }
      }
    }
  }
  return;
}

