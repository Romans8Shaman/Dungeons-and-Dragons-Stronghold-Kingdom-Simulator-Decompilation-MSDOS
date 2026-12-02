/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90e6;
extern int FN f_1337_005c();
extern int FN f_136f_0034();


uint FN x_3247_2d75(void)
{
  byte bVar1;
  char cVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  byte local_9;
  byte local_8;
  byte local_7;
  uint local_6;
  uint local_4;
  
  local_4 = 0;
  local_8 = 0xff;
  local_6 = 0;
  local_9 = 0xff;
  for (local_7 = 0; local_7 < g_90e6; local_7 = local_7 + 1) {
    if ((*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_7 << 2) + 0x3f) == '\0') &&
       (local_4 < *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_7 << 2) + 0x45))) {
      local_8 = local_7;
      local_4 = *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_7 << 2) + 0x45);
    }
    if ((*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_7 << 2) + 0x3f) != '\0') &&
       (local_6 < *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_7 << 2) + 0x45))) {
      local_9 = local_7;
      local_6 = *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)local_7 << 2) + 0x45);
    }
  }
  if ((local_9 != 0xff) && (0xe < local_6)) {
    bVar1 = f_1337_005c(g_9097);
    uVar4 = (uint)bVar1;
    do {
      uVar5 = (undefined2)((ulong)g_908e >> 0x10);
      iVar3 = (int)g_908e;
      if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 0x1a))) == local_9) &&
         (cVar2 = f_136f_0034(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37))),
                                      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 2)))), cVar2 == '\0')) {
        return uVar4;
      }
      uVar4 = uVar4 + 1;
      if (g_9097 <= uVar4) {
        uVar4 = 0;
      }
    } while (uVar4 != bVar1);
  }
  if ((local_8 != 0xff) && (0x1d < local_4)) {
    bVar1 = f_1337_005c(g_9097);
    uVar4 = (uint)bVar1;
    do {
      uVar5 = (undefined2)((ulong)g_908e >> 0x10);
      iVar3 = (int)g_908e;
      if (((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 0x1a))) == local_8) &&
          (cVar2 = f_136f_0034(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37))),
                                       *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 2)))), cVar2 == '\0'))
         && ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 0x33))) & 3) == 0)) {
        return uVar4;
      }
      uVar4 = uVar4 + 1;
      if (g_9097 <= uVar4) {
        uVar4 = 0;
      }
    } while (uVar4 != bVar1);
  }
  bVar1 = f_1337_005c(g_9097);
  return (uint)bVar1;
}

