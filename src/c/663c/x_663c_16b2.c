#include "ghidra.h"
extern u32 FAR g_908e;
extern int FN f_1337_005c();


undefined2 FN x_663c_16b2(int param_1)
{
  undefined4 uVar1;
  char cVar2;
  byte bVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)g_908e >> 0x10);
  if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x1a))) == -1) {
    uVar4 = 0;
  }
  else {
    uVar1 = *((undefined4 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)((int)g_908e + param_1 * 0x37 + 0x1a) << 2)));
    cVar2 = *((char FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x2f)));
    if (cVar2 == '\x04') {
      bVar3 = f_1337_005c(5);
      if (bVar3 < 4) {
        uVar4 = 1;
      }
      else {
        uVar4 = 0;
      }
    }
    else if (cVar2 == '\x05') {
      cVar2 = f_1337_005c(3);
      if (cVar2 == '\0') {
        uVar4 = 1;
      }
      else {
        uVar4 = 0;
      }
    }
    else {
      bVar3 = f_1337_005c(4);
      if (bVar3 < 2) {
        uVar4 = 1;
      }
      else {
        uVar4 = 0;
      }
    }
  }
  return uVar4;
}

