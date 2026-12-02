/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern u16 FAR g_8991;
extern u16 FAR g_8993;


undefined2 FN x_663c_0904(byte param_1)
{
  uint uVar1;
  sdword sVar2;
  sdword b;
  
  if (*(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87) < 0xb) {
    uVar1 = *(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87);
  }
  else {
    uVar1 = 10;
  }
  b = 10;
  sVar2 = LXMUL(CONCAT22(g_8993,g_8991),(ulong)uVar1);
  sVar2 = LDIV(sVar2,b);
  return (int)sVar2;
}

