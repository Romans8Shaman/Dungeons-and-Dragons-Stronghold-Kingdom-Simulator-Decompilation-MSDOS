#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern u16 FAR g_9266;
extern int FN f_5236_0121();
extern int FN f_5236_01b9();


undefined2 FN x_5236_01ed(uint param_1,int param_2)
{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  sdword sVar4;
  
  sVar4 = LXRSH(CONCAT22(param_2 + (uint)(0xffec < param_1),param_1 + 0x13),4);
  uVar2 = (uint)sVar4;
  uVar3 = 0;
  while( true ) {
    uVar3 = f_5236_0121(uVar3);
    if (uVar3 == 0) {
      return 0;
    }
    if (g_9266 <= uVar3) break;
    uVar1 = *((uint FAR*)MK_FP((u16)((u32)(sVar4)>>16),(u16)(0x0)));
    if ((*(int FAR*)&g_0002 == 0) && (uVar2 <= uVar1)) {
      *((uint FAR*)MK_FP((u16)((u32)(sVar4)>>16),(u16)(0x0))) = uVar2;
      *(undefined2 FAR*)&g_0002 =
           *(undefined2 FAR*)((char FAR*)g_0004 + 4);
      if (uVar2 < uVar1) {
        *((int FAR*)MK_FP((u16)((u32)(sVar4)>>16),(u16)(0x0))) = uVar1 - uVar2;
        *(undefined2 FAR*)&g_0002 = 0;
        *(uint FAR*)((char FAR*)g_0004 + 4) = uVar3;
        f_5236_01b9(uVar3 + uVar2);
      }
      return 4;
    }
  }
  return 0;
}

