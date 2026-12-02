/* sks: ret=al near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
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
    if (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)bVar1 << 2) + 0x86) != '\0') break;
    bVar1 = bVar1 + 1;
  }
  return bVar1;
}

