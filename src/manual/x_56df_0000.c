/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


uint FN x_56df_0000(byte param_1)
{
  int iVar1;
  uint uVar2;
  sdword sVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint local_4;
  
  if (*(int FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x4d) == 0) {
    uVar2 = (uint)(param_1 >> 6) << 8;
  }
  else {
    uVar5 = 0;
    uVar4 = *(undefined2 FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x4d);
    sVar3 = LXMUL(100,(ulong)*(uint FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x4f));
    sVar3 = LDIV(sVar3,CONCAT22(uVar5,uVar4));
    uVar2 = (uint)sVar3;
    if (200 < uVar2) {
      uVar2 = 200;
    }
    uVar5 = 0;
    uVar4 = *(undefined2 FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x4d);
    sVar3 = LXMUL(100,(ulong)*(uint FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x5b));
    sVar3 = LDIV(sVar3,CONCAT22(uVar5,uVar4));
    local_4 = (uint)sVar3;
    if (200 < local_4) {
      local_4 = 200;
    }
    uVar5 = 0;
    uVar4 = *(undefined2 FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x4d);
    sVar3 = LXMUL(100,(long)*(int FAR*)((char FAR*)*((char FAR* FAR*)MK_S117a((uint)param_1 << 2)) + 0x54));
    sVar3 = LDIV(sVar3,CONCAT22(uVar5,uVar4));
    iVar1 = (int)sVar3;
    if (iVar1 < 0) {
      iVar1 = 0;
    }
    if (200 < iVar1) {
      iVar1 = 200;
    }
    uVar2 = (uVar2 + local_4 + iVar1) / 6;
  }
  return uVar2;
}

