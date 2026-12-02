#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u16 FAR g_8a09;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_12c4_0039();
extern int FN f_1322_002a();
extern int FN f_1322_0034();
extern int FN f_1337_007a();
extern int FN f_456d_2da3();




void FN x_456d_2e4c(int param_1,int param_2)
{
  uint *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined1 local_a6 [80];
  undefined1 local_56 [80];
  int local_6;
  byte local_3;
  
  puVar1 = ((uint FAR*)MK_S095d(param_2 * 0x128 + g_8a09 + param_1 * 2 + 0x128));
  *puVar1 = *puVar1 | 3;
  iVar3 = g_9097;
  while (iVar3 = iVar3 + -1, -1 < iVar3) {
    uVar4 = (undefined2)((ulong)g_908e >> 0x10);
    if ((*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar3 * 0x37))) == param_1) &&
       (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar3 * 0x37 + 2))) == param_2)) {
      local_6 = f_456d_2da3(param_1,param_2);
      uVar4 = (undefined2)((ulong)g_908e >> 0x10);
      if (local_6 < 0) {
        local_3 = *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar3 * 0x37 + 0xd)));
        if (*((char FAR*)MK_S095d((uint)local_3 * 0x95 + 0x26d6)) == '\0') {
          uVar5 = 0xa000;
          uVar2 = 0x195d;
          f_1322_002a(local_a6);
          uVar4 = f_1337_007a(local_56);
          f_12c4_0039(uVar4,uVar2,uVar5);
        }
        f_1322_0034(iVar3);
      }
      else {
        *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + iVar3 * 0x37))) = local_6;
      }
    }
  }
  return;
}

