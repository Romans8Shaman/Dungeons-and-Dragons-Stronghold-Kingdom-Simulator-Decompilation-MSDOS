#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u32 FAR g_8995;
extern u16 FAR g_8999;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90e6;


void FN x_488d_190b(byte param_1)
{
  uint uVar1;
  uint uVar2;
  byte bVar3;
  uint uVar4;
  uint uVar5;
  undefined2 uVar6;
  uint local_a;
  uint local_8;
  byte local_6;
  byte local_5;
  uint local_4;
  
  local_8 = 0xffff;
  local_a = 0xffff;
  local_5 = 0xff;
  local_6 = 0xff;
  if (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x3f) == '\0') {
    for (bVar3 = 0; bVar3 < g_90e6; bVar3 = bVar3 + 1) {
      if (((*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x3d) != '\0') &&
          (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x3f) ==
           *(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x3f))) &&
         (uVar1 = *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x39) -
                  *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x39),
         uVar4 = (int)uVar1 >> 0xf,
         uVar2 = *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x3b) -
                 *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x3b),
         uVar5 = (int)uVar2 >> 0xf, uVar1 = ((uVar1 ^ uVar4) - uVar4) + ((uVar2 ^ uVar5) - uVar5),
         uVar1 < local_8)) {
        local_8 = uVar1;
        local_5 = bVar3;
      }
    }
  }
  else {
    for (bVar3 = 0; bVar3 < g_90e6; bVar3 = bVar3 + 1) {
      if (((*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x3d) != '\0') &&
          (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x3f) == '\0')) &&
         (uVar1 = *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x39) -
                  *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x39),
         uVar4 = (int)uVar1 >> 0xf,
         uVar2 = *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar3 << 2)) + 0x3b) -
                 *(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x3b),
         uVar5 = (int)uVar2 >> 0xf,
         uVar1 = ((uVar1 ^ uVar4) - uVar4) + ((uVar2 ^ uVar5) - uVar5) * 2, uVar1 < local_a)) {
        local_a = uVar1;
        local_6 = bVar3;
      }
    }
  }
  for (uVar1 = 0; uVar1 < g_9097; uVar1 = uVar1 + 1) {
    uVar6 = (undefined2)((ulong)g_908e >> 0x10);
    if ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar1 * 0x37 + 0x1a))) == param_1) &&
       (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar1 * 0x37 + 0x1a))) = local_5, local_6 != 0xff)) {
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar1 * 0x37 + 8))) =
           *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_6 << 2)) + 0x39);
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar1 * 0x37 + 10))) =
           *(undefined2 FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)local_6 << 2)) + 0x3b);
    }
  }
  for (local_4 = 0xf8; local_4 < g_8999; local_4 = local_4 + 1) {
    uVar6 = (undefined2)((ulong)g_8995 >> 0x10);
    if (*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + local_4 * 9 + 2))) == param_1) {
      *((undefined1 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + local_4 * 9 + 2))) = 0xff;
    }
  }
  return;
}

