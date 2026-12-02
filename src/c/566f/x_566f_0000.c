/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


int FN x_566f_0000(byte param_1)
{
  undefined4 uVar1;
  int iVar2;
  
  if (*(char FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x2f) == -1) {
    iVar2 = (uint)(param_1 >> 6) << 8;
  }
  else {
    uVar1 = *((undefined4 FAR*)MK_S117a((uint)param_1 << 2));
    iVar2 = CONCAT11((char)(((uint)param_1 << 2) >> 8),*((undefined1 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x2f))));
  }
  return iVar2;
}

