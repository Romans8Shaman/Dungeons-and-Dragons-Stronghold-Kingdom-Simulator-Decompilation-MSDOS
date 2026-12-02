/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"


int FN x_566f_0000(byte param_1)
{
  undefined4 uVar1;
  int iVar2;
  
  if (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x2f) == -1) {
    iVar2 = (uint)(param_1 >> 6) << 8;
  }
  else {
    uVar1 = *(undefined4 FAR*)((uint)param_1 << 2);
    iVar2 = CONCAT11((char)(((uint)param_1 << 2) >> 8),*((undefined1 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x2f))));
  }
  return iVar2;
}

