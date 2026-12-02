/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u16 FAR g_8991;
extern u16 FAR g_8993;


undefined2 FN x_663c_0904(byte param_1)
{
  uint uVar1;
  sdword sVar2;
  sdword b;
  
  if (*(uint FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x87) < 0xb) {
    uVar1 = *(uint FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x87);
  }
  else {
    uVar1 = 10;
  }
  b = 10;
  sVar2 = LXMUL(CONCAT22(g_8993,g_8991),(ulong)uVar1);
  sVar2 = LDIV(sVar2,b);
  return (int)sVar2;
}

