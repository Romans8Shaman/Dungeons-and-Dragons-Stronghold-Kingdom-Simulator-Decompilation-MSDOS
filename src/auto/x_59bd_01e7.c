#include "ghidra.h"
extern s8 FAR g_0438;
extern char FAR g_240d[];
extern s8 FAR g_8ff5;
extern int FN f_0000_2747();


void FN x_59bd_01e7(undefined4 param_1)
{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  
  if (g_0438 != '\0') {
    f_0000_2747(0x6e77,DGSEG);
  }
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = *((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17)));
  if (*((char FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0xe))) != '\0') {
    uVar2 = *((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17)));
    pcVar1 = ((char FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0xe)));
    *pcVar1 = *pcVar1 + -1;
  }
  g_8ff5 = 1;
  return;
}

