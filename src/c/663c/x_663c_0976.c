/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


int FN x_663c_0976(byte param_1)
{
  int iVar1;
  
  if (*(uint FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x87) < 0xb) {
    iVar1 = *(int FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x87) * 10;
  }
  else {
    iVar1 = 100;
  }
  return iVar1;
}

