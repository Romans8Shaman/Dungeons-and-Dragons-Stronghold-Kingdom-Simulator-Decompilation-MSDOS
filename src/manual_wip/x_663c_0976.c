/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"


int FN x_663c_0976(byte param_1)
{
  int iVar1;
  
  if (*(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87) < 0xb) {
    iVar1 = *(int FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87) * 10;
  }
  else {
    iVar1 = 100;
  }
  return iVar1;
}

