#include "ghidra.h"
extern u32 FAR g_8995;
extern u16 FAR g_8a09;
extern u32 FAR g_8a0d;
extern int FN f_1379_0043();




undefined2 FN x_403f_3c93(int param_1,int param_2,char param_3,uint param_4)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  
  if (*(char FAR*)((int)g_8995 + *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + param_1 * 0x78 + param_2 * 2))) * 9
               + 2) == param_3) {
    iVar1 = f_1379_0043(param_1);
    uVar3 = 0;
    for (iVar2 = -2; iVar2 < 2; iVar2 = iVar2 + 1) {
      uVar3 = uVar3 | *((uint FAR*)MK_DG((int)g_8a09 + param_2 * 0x128 + (iVar1 + iVar2) * 2));
    }
    if ((param_4 & uVar3) == 0) {
      return 1;
    }
  }
  return 0;
}

