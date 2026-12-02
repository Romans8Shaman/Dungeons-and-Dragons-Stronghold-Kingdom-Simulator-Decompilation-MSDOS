#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_1356_0034();


undefined2 FN x_5833_00d1(void)
{
  byte bVar1;
  undefined2 uVar2;
  
  bVar1 = f_1356_0034();
  if ((bVar1 == 0xff) || (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)bVar1 << 2)) + 0x34) == '\0')) {
    uVar2 = 0x6b2f;
  }
  else {
    uVar2 = 0x6b34;
  }
  return uVar2;
}

