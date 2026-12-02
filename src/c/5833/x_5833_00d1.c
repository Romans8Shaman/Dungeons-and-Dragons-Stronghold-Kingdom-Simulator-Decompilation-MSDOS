/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_1356_0034();


undefined2 FN x_5833_00d1(void)
{
  byte bVar1;
  undefined2 uVar2;
  
  bVar1 = f_1356_0034();
  if ((bVar1 == 0xff) || (*(char FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)bVar1 << 2)) + 0x34) == '\0')) {
    uVar2 = 0x6b2f;
  }
  else {
    uVar2 = 0x6b34;
  }
  return uVar2;
}

