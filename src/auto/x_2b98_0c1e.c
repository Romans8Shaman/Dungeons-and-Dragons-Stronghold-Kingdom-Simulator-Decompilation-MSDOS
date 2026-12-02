#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


undefined2 FN x_2b98_0c1e(byte param_1,byte param_2)
{
  byte bVar1;
  undefined2 uVar2;
  
  bVar1 = *(byte FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + (uint)param_2 + 0x29);
  if (bVar1 < 4) {
    uVar2 = 0xfd;
  }
  else if (bVar1 < 6) {
    uVar2 = 0xfe;
  }
  else if (bVar1 < 9) {
    uVar2 = 0xff;
  }
  else if (bVar1 < 0xd) {
    uVar2 = 0;
  }
  else if (bVar1 < 0x10) {
    uVar2 = 1;
  }
  else if (bVar1 < 0x12) {
    uVar2 = 2;
  }
  else {
    uVar2 = 3;
  }
  return uVar2;
}

