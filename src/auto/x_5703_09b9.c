#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u32 FAR g_8995;
extern u16 FAR g_8a09;
extern int FN f_1379_0043();




int FN x_5703_09b9(int param_1,byte param_2)
{
  int iVar1;
  uint uVar2;
  byte bVar3;
  int iVar4;
  uint uVar5;
  
  iVar1 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + param_1 * 9 + 4))));
  uVar5 = 0;
  for (iVar4 = 0; iVar4 < 4; iVar4 = iVar4 + 1) {
    uVar5 = uVar5 | *((uint FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8a09 +
                              *(int *)((int)g_8995 + param_1 * 9 + 6) * 0x128 +
                              (iVar1 + iVar4) * 2 + -4))) & 0x3000;
  }
  uVar2 = 0x1000 << (*(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_2 << 2)) + 0x3f) & 0x1f);
  bVar3 = (byte)(uVar2 >> 8);
  if (uVar2 == uVar5) {
    iVar1 = CONCAT11(bVar3,1);
  }
  else {
    iVar1 = (uint)bVar3 << 8;
  }
  return iVar1;
}

