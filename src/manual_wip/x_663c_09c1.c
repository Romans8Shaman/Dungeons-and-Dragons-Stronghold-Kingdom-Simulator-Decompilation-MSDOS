/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_663c_0904();


int FN x_663c_09c1(byte param_1)
{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)*(undefined4 FAR*)((uint)param_1 << 2) >> 0x10);
  iVar3 = (char FAR*)*(char FAR* FAR*)((uint)param_1 << 2);
  uVar1 = *((undefined2 FAR*)MK_S117a(iVar3 + 0x58));
  iVar3 = *((int FAR*)MK_S117a(iVar3 + 0x56));
  iVar2 = f_663c_0904(CONCAT11((char)((uint)uVar1 >> 8),param_1),iVar3,uVar1);
  return iVar3 + iVar2;
}

