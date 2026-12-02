/* sks: ret=ax near=0 */
/* r15: regenerated with current g2c (r8+ fixes) to replace a deep-suspect r7 C */
#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u8 FAR g_073c;
extern int FN f_12ef_0070();


int FN x_456d_0617(int param_1,int param_2)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  int local_14;
  int local_12;
  undefined1 local_c [2];
  undefined1 local_a [2];
  undefined1 local_8 [2];
  undefined1 local_6 [2];
  int local_4;
  
  iVar1 = f_12ef_0070(param_1,0xffff,local_6);
  iVar2 = f_12ef_0070(param_1,0,local_a);
  if (*((byte FAR*)MK_S095d(param_2 * 0x27 + 0x11b)) < 2) {
    local_12 = f_12ef_0070(param_1 + 1,0xffff,local_8);
    local_14 = f_12ef_0070(param_1 + 1,0,local_c);
  }
  else if (*((byte FAR*)MK_S095d(param_2 * 0x27 + 0x11b)) < 3) {
    local_12 = f_12ef_0070(param_1 + 2,0xffff,local_8);
    local_14 = f_12ef_0070(param_1 + 2,0,local_c);
  }
  else {
    local_12 = f_12ef_0070(param_1 + 4,0xffff,local_8);
    local_14 = f_12ef_0070(param_1 + 4,0,local_c);
  }
  uVar3 = (uint)g_073c;
  local_4 = iVar2 + iVar1 + local_12 + local_14 >> 2;
  if ((int)(iVar1 - uVar3) < (int)(local_12 - uVar3)) {
    iVar2 = iVar1 - uVar3;
  }
  else {
    iVar2 = local_12 - uVar3;
  }
  if (local_4 < iVar2) {
    if ((int)(iVar1 - uVar3) < (int)(local_12 - uVar3)) {
      local_4 = iVar1 - uVar3;
    }
    else {
      local_4 = local_12 - uVar3;
    }
  }
  return local_4;
}

