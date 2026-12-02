/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern int FN f_1337_005c();


int FN x_4d16_04cd(undefined4 param_1,byte param_2)
{
  undefined4 uVar1;
  byte bVar2;
  byte bVar4;
  int iVar3;
  byte local_4;
  
  uVar1 = *((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17)));
  bVar2 = *((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x1a)));
  if (bVar2 == 0xff) {
    local_4 = 6;
  }
  else {
    uVar1 = *((undefined4 FAR*)MK_S117a((uint)bVar2 << 2));
    local_4 = *((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + (uint)param_2 + 0x29)));
  }
  bVar2 = f_1337_005c(0x28);
  bVar4 = (byte)(bVar2 + 1 >> 8);
  if ((uint)local_4 < bVar2 + 1) {
    iVar3 = (uint)bVar4 << 8;
  }
  else {
    iVar3 = CONCAT11(bVar4,1);
  }
  return iVar3;
}

