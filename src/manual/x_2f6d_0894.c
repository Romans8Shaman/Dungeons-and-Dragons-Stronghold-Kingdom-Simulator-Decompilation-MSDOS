/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern u32 FAR g_908e;


int FN x_2f6d_0894(int param_1)
{
  uint uVar1;
  int iVar2;
  byte bVar3;
  byte local_3;
  
  local_3 = 0;
  for (bVar3 = 0; bVar3 < g_8ffe; bVar3 = bVar3 + 1) {
    if (((*((int FAR*)MK_S0726((uint)bVar3 * 0x34 + 0x1b)) == param_1) &&
        (*((char FAR*)MK_S0726((uint)bVar3 * 0x34 + 0x25)) != '\x02')) &&
       ((*((uint FAR*)MK_S0726((uint)bVar3 * 0x34 + 0x2b)) & 0xae4) == 0)) {
      local_3 = local_3 + 1;
    }
  }
  uVar1 = (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0xe))) + 0xf) / 0x10;
  if (uVar1 < local_3) {
    iVar2 = 0;
  }
  else {
    iVar2 = uVar1 - local_3;
  }
  return iVar2;
}

