#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u32 FAR g_8995;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_8a0d;
extern int FN f_12ef_002a();


void FN x_5c75_0643(void)
{
  byte bVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int local_a;
  
  for (local_a = -10; local_a < 0xb; local_a = local_a + 1) {
    for (iVar5 = -0x14; iVar5 < 3; iVar5 = iVar5 + 1) {
      iVar3 = g_899f + local_a;
      iVar4 = g_899d + iVar5;
      cVar2 = f_12ef_002a(iVar3,iVar4);
      if (cVar2 != '\0') {
        uVar6 = (undefined2)((ulong)g_8a0d >> 0x10);
        bVar1 = *(byte FAR*)((int)g_8995 +
                         *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + iVar3 * 0x78 + iVar4 * 2))) * 9);
        if (*((char FAR*)MK_S095d((uint)bVar1 * 0x27 + 300)) != '\0') {
          *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + iVar3 * 0x78 + iVar4 * 2))) =
               (uint)bVar1 + (uint)*((byte FAR*)MK_S095d((uint)bVar1 * 0x27 + 300));
        }
      }
    }
  }
  return;
}

