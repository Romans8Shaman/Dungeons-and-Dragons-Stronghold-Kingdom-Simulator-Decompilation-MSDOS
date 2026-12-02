/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern int FN f_1356_0034();


int FN x_6c74_0b40(void)
{
  byte bVar1;
  int iVar2;
  
  bVar1 = f_1356_0034();
  if (bVar1 == 0xff) {
    iVar2 = 0;
  }
  else if (*(byte FAR*)((char FAR*)*(char FAR* FAR*)((uint)bVar1 << 2) + 0x86) < 5) {
    iVar2 = 0x14;
  }
  else {
    iVar2 = (uint)*(byte FAR*)((char FAR*)*(char FAR* FAR*)((uint)bVar1 << 2) + 0x86) * 4 + 0x14;
  }
  return iVar2;
}

