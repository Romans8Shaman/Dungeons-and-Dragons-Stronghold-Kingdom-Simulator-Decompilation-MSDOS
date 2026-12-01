#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern u16 FAR g_9266;
extern int FN f_5236_0121();
extern int FN f_5236_01b9();


undefined2 FN x_5236_04ec(uint param_1,int param_2)
{
  uint uVar1;
  undefined2 uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  sdword sVar6;
  uint local_c;
  
  sVar6 = LXRSH(CONCAT22(param_2 + (uint)(0xffec < param_1),param_1 + 0x13),4);
  uVar1 = (uint)sVar6;
  uVar3 = 0;
  uVar4 = 0;
  while( true ) {
    uVar3 = f_5236_0121(uVar3);
    if (uVar3 == 0) break;
    if ((*(int FAR*)&g_0002 == 0) && (uVar1 <= *((uint FAR*)MK_FP((u16)((u32)(sVar6)>>16),(u16)(0x0))))) {
      uVar4 = uVar3;
    }
  }
  if (uVar4 == 0) {
    uVar2 = 0;
  }
  else {
    uVar3 = *((uint FAR*)MK_FP((u16)((u32)(sVar6)>>16),(u16)(0x0)));
    uVar5 = uVar4;
    local_c = *(uint FAR*)((char FAR*)g_0004 + 4);
    if (uVar1 < uVar3) {
      *((int FAR*)MK_FP((u16)((u32)(sVar6)>>16),(u16)(0x0))) = uVar3 - uVar1;
      uVar5 = uVar4 + (uVar3 - uVar1);
      local_c = uVar4;
    }
    *((uint FAR*)MK_FP((u16)((u32)(sVar6)>>16),(u16)(0x0))) = uVar1;
    *(uint FAR*)&g_0002 = local_c;
    f_5236_01b9(uVar5);
    if (uVar5 < g_9266) {
      g_9266 = uVar5;
    }
    uVar2 = 4;
  }
  return uVar2;
}

