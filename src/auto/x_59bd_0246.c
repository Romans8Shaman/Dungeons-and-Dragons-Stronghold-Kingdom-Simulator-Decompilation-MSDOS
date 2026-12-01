#include "ghidra.h"


void FN x_59bd_0246(undefined4 param_1)
{
  char *pcVar1;
  undefined4 uVar2;
  
  uVar2 = *((undefined4 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x17)));
  pcVar1 = ((char FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 0xe)));
  *pcVar1 = *pcVar1 + '\x01';
  return;
}

