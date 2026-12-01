#include "ghidra.h"
extern s8 FAR g_07e2;


void FN x_2b98_0a53(undefined4 param_1)
{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0xe))) = 0xff;
  *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0xc))) = 0xff;
  *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x10))) = 0;
  *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0xd))) = 0;
  *((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) = *((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2b))) & 0xfff5;
  *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x2e))) = 0;
  g_07e2 = 0;
  return;
}

