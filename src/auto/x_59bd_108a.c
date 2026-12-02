#include "ghidra.h"
extern u8 FAR g_00d9;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_908e;
extern u8 FAR g_9096;
extern u16 FAR g_9097;
extern int FN f_12c4_003e();
extern int FN f_1337_007a();
extern int FN f_59bd_11d2();


void FN x_59bd_108a(void)
{
  char *pcVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  undefined1 local_52 [80];
  
  for (uVar4 = 0; uVar4 < g_9097; uVar4 = uVar4 + 1) {
    uVar5 = (undefined2)((ulong)g_908e >> 0x10);
    iVar3 = (int)g_908e;
    if (((g_899f - 2U <= *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37)))) &&
        (*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37))) <= g_899f + 1U)) &&
       (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 2))) == g_899d)) {
      pcVar1 = ((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 0xd)));
      *pcVar1 = *pcVar1 + '\x01';
      uVar5 = (undefined2)((ulong)g_908e >> 0x10);
      if (0x29 < *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 0xd)))) {
        *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 0xd))) = 0;
      }
      uVar2 = 0x195d;
      uVar5 = f_1337_007a(local_52);
      f_12c4_003e(uVar5,uVar2);
    }
  }
  g_00d9 = 0;
  g_9096 = 0;
  f_59bd_11d2(1);
  return;
}

