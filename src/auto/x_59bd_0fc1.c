#include "ghidra.h"
extern u32 FAR g_8995;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_8a0d;
extern int FN f_12c4_003e();
extern int FN f_12ef_0039();
extern int FN f_1337_007a();


void FN x_59bd_0fc1(char param_1)
{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined1 local_54 [81];
  byte local_3;
  
  iVar1 = *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)(g_899f * 0x78 + (int)g_8a0d + g_899d * 2 + -0x78)));
  if (0xf7 < iVar1) {
    uVar3 = (undefined2)((ulong)g_8995 >> 0x10);
    local_3 = *((char FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar1 * 9))) + param_1;
    if (0xf7 < local_3) {
      local_3 = 0;
    }
    *((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar1 * 9))) = local_3;
    f_12ef_0039();
    uVar2 = 0x195d;
    uVar3 = f_1337_007a(local_54);
    f_12c4_003e(uVar3,uVar2);
  }
  return;
}

