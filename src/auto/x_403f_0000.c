#include "ghidra.h"
extern char FAR g_23fc[];
extern u16 FAR g_8a05;
extern u32 FAR g_8a09;
extern s8 FAR g_8f90;




char * FN x_403f_0000(int param_1,int param_2)
{
  int iVar1;
  char NP *pcVar2;
  int iVar3;
  undefined2 uVar4;
  int local_4;
  
  if ((((param_1 < 0) || (param_2 < 0)) || (0x93 < param_1 + 1)) || (0x3b < param_2 + 1)) {
    g_8f90 = 2;
    pcVar2 = (char FAR*)g_23fc + 4;
  }
  else {
    uVar4 = (undefined2)((ulong)g_8a09 >> 0x10);
    if (((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)((int)g_8a09 + param_2 * 0x128 + param_1 * 2))) & 3) == 0) &&
       ((*((uint FAR*)MK_FP((u16)((u32)(g_8a09)>>16),(u16)(param_2 * 0x128 + (int)g_8a09 + param_1 * 2 + 0x128))) & 3) == 0)) {
      local_4 = (int)*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x94));
      iVar1 = (int)*((char FAR*)MK_DG(param_2 * 0x94 + g_8a05 + param_1 + 0x95));
      iVar3 = local_4;
      if (iVar1 < local_4) {
        iVar3 = iVar1;
      }
      if (local_4 < iVar1) {
        local_4 = iVar1;
      }
      if (local_4 - iVar3 < 9) {
        g_8f90 = 3;
        pcVar2 = (char FAR*)g_23fc + 5;
      }
      else {
        pcVar2 = ((char FAR*)MK_DG(local_4 - iVar3 & 0xff00));
      }
    }
    else {
      g_8f90 = 1;
      pcVar2 = (char FAR*)g_23fc + 4;
    }
  }
  return pcVar2;
}

