#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_456d_3200();


void FN x_488d_000e(void)
{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined2 uVar7;
  
  for (uVar6 = 0; uVar6 < g_9097; uVar6 = uVar6 + 1) {
    *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar6 * 0x37 + 0x18))) = 0;
  }
  uVar6 = 0;
  do {
    if (g_9097 <= uVar6) {
      return;
    }
    uVar7 = (undefined2)((ulong)g_908e >> 0x10);
    iVar3 = (int)g_908e;
    if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar6 * 0x37 + 0x18))) == '\0') {
      cVar1 = *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar3 + uVar6 * 0x37 + 0xd) * 0x95 + 0x26d6)));
      iVar2 = f_456d_3200(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar6 * 0x37))));
      iVar3 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar6 * 0x37 + 2)));
      for (uVar5 = 0; uVar5 < g_9097; uVar5 = uVar5 + 1) {
        uVar7 = (undefined2)((ulong)g_908e >> 0x10);
        iVar4 = (int)g_908e;
        if (((*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 2))) == iVar3) &&
            (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar4 + uVar5 * 0x37 + 0xd) * 0x95 + 0x26d6))) != cVar1)) &&
           (iVar4 = f_456d_3200(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37)))), iVar4 == iVar2)) {
          *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar6 * 0x37 + 0x18))) = 1;
          *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar5 * 0x37 + 0x18))) = 1;
          break;
        }
      }
    }
    uVar6 = uVar6 + 1;
  } while( true );
}

