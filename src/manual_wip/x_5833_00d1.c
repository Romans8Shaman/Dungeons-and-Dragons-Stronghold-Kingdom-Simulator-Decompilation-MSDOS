/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern int FN f_1356_0034();


undefined2 FN x_5833_00d1(void)
{
  byte bVar1;
  undefined2 uVar2;
  
  bVar1 = f_1356_0034();
  if ((bVar1 == 0xff) || (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)bVar1 << 2) + 0x34) == '\0')) {
    uVar2 = 0x6b2f;
  }
  else {
    uVar2 = 0x6b34;
  }
  return uVar2;
}

