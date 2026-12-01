#include "ghidra.h"
extern int FN f_0000_2d9b();


int FN x_2463_0132(undefined4 param_1)
{
  int iVar1;
  
  iVar1 = f_0000_2d9b((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
  if ((iVar1 == 0) || (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar1 + -1))) != '\\')) {
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar1))) = 0x5c;
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar1 + 1))) = 0;
  }
  return (int)param_1;
}

