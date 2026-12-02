#include "ghidra.h"
extern u8 FAR g_909d;


uint FN x_50b7_0000(void)
{
  uint uVar1;
  
  if (*((char FAR*)MK_DG(g_909d + 0x5de4)) == '\0') {
    uVar1 = 10;
  }
  else {
    uVar1 = (uint)(0x3c / (ulong)(long)(int)(uint)*((byte FAR*)MK_DG(g_909d + 0x5de4)));
    if (uVar1 == 0) {
      uVar1 = 1;
    }
    if (9 < uVar1) {
      uVar1 = 10;
    }
  }
  return uVar1;
}

