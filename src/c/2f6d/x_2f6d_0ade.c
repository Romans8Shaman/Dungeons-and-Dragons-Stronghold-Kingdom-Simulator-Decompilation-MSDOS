#include "ghidra.h"
extern u32 FAR g_908e;
extern int FN f_2f6d_0941();


void FN x_2f6d_0ade(int param_1,int param_2,int param_3,undefined2 param_4,undefined2 param_5)
{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x2f))) = 0;
  *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x30))) = 0;
  uVar4 = (undefined2)((ulong)g_908e >> 0x10);
  iVar3 = (int)g_908e;
  iVar1 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + param_1 * 0x37 + 8)));
  iVar2 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + param_1 * 0x37 + 10)));
  if ((*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + param_1 * 0x37))) == param_2) &&
     (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + param_1 * 0x37 + 2))) == param_3)) {
    param_2 = 0;
    param_3 = 0;
  }
  *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + param_1 * 0x37 + 8))) = param_2;
  *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 10))) = param_3;
  if ((iVar1 != 0) || (iVar2 != 0)) {
    f_2f6d_0941(iVar1,iVar2,
                  CONCAT11((char)((uint)(param_1 * 0x37) >> 8),
                           *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x1a)))),param_4,
                  param_5);
  }
  if ((param_2 != 0) || (param_3 != 0)) {
    f_2f6d_0941(param_2,param_3,
                  CONCAT11((char)((uint)(param_1 * 0x37) >> 8),
                           *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x1a)))),param_4,
                  param_5);
  }
  return;
}

