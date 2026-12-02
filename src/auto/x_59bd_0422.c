#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u8 FAR g_90de;


undefined2 FN x_59bd_0422(byte param_1,int param_2)
{
  byte bVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  
  if (((undefined1 FAR*)&g_90de)[param_1] == -1) {
    uVar3 = 0x6e74;
  }
  else {
    uVar2 = *(undefined4 FAR*)((uint)(byte)((undefined1 FAR*)&g_90de)[param_1] << 2);
    bVar1 = *((byte FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0x2f)));
    if (param_2 == 1) {
      uVar3 = *((undefined2 FAR*)MK_S117a((uint)bVar1 * 4 + 0x123));
    }
    else {
      uVar3 = *((undefined2 FAR*)MK_S117a((uint)bVar1 * 4 + 0x107));
    }
  }
  return uVar3;
}

