#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_91e6;


undefined2 FN x_403f_1470(byte param_1)
{
  undefined4 uVar1;
  byte bVar2;
  char cVar3;
  int iVar4;
  undefined2 uVar5;
  
  if (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x3f) == '\0') {
    cVar3 = (char)(*(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x45) / 10);
    bVar2 = cVar3 + 2;
    uVar5 = (undefined2)((ulong)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) >> 0x10);
    iVar4 = (int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
    if ((uint)(*((int FAR*)MK_S117a(iVar4 + 0x4d)) * 2 + *((int FAR*)MK_S117a(iVar4 + 0x4d))) >> 1 <=
        *(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x4f)) {
      bVar2 = cVar3 + 4;
    }
  }
  else {
    bVar2 = g_91e6 / 2 + 1;
  }
  if (10 < bVar2) {
    bVar2 = 10;
  }
  uVar1 = *((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
  *((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0xa4))) = bVar2;
  return CONCAT11((char)(((uint)param_1 << 2) >> 8),bVar2);
}

