#include "ghidra.h"
extern u32 FAR g_8995;


void FN x_2463_1697(void)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < 0xf8; iVar1 = iVar1 + 1) {
    *((undefined1 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar1 * 9))) = (char)iVar1;
    *((undefined1 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar1 * 9 + 1))) = 0xff;
    *((undefined1 FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar1 * 9 + 2))) = 0xff;
  }
  return;
}

