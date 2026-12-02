#include "ghidra.h"
extern u8 FAR g_90e6;


byte FN x_3ce8_1b1d(void)
{
  byte bVar1;
  
  bVar1 = 0;
  while( true ) {
    if (g_90e6 <= bVar1) {
      return 0xff;
    }
    if (*(char FAR*)((int)*(undefined4 FAR*)((uint)bVar1 << 2) + 0x86) != '\0') break;
    bVar1 = bVar1 + 1;
  }
  return bVar1;
}

