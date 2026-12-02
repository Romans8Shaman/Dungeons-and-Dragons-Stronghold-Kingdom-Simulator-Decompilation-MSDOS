#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern int FN f_12ff_0020();


void FN x_5c75_1f25(void)
{
  undefined4 uVar1;
  bool bVar2;
  int iVar3;
  
  bVar2 = false;
  for (iVar3 = 0; iVar3 < (int)(uint)g_8ffe; iVar3 = iVar3 + 1) {
    uVar1 = *((undefined4 FAR*)MK_S0726(iVar3 * 0x34 + 0x1d));
    if (*((char FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 1))) == '\x02') {
      if (bVar2) {
        *((undefined2 FAR*)MK_S0726(iVar3 * 0x34)) = 0x6e;
        *((undefined2 FAR*)MK_S0726(iVar3 * 0x34 + 2)) = 0xb;
      }
      else {
        *((undefined2 FAR*)MK_S0726(iVar3 * 0x34)) = 0x2b;
        *((undefined2 FAR*)MK_S0726(iVar3 * 0x34 + 2)) = 2;
      }
      bVar2 = true;
    }
    else {
      uVar1 = *((undefined4 FAR*)MK_S0726(iVar3 * 0x34 + 0x1d));
      if (*((char FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 1))) == '\x01') {
        *((undefined2 FAR*)MK_S0726(iVar3 * 0x34)) = 0x3d;
        *((undefined2 FAR*)MK_S0726(iVar3 * 0x34 + 2)) = 0x12;
      }
      else {
        uVar1 = *((undefined4 FAR*)MK_S0726(iVar3 * 0x34 + 0x1d));
        if (*((char FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 1))) == '\v') {
          *((undefined2 FAR*)MK_S0726(iVar3 * 0x34)) = 0x56;
          *((undefined2 FAR*)MK_S0726(iVar3 * 0x34 + 2)) = 0x14;
        }
      }
    }
  }
  f_12ff_0020();
  f_12ff_0020();
  f_12ff_0020();
  f_12ff_0020();
  return;
}

