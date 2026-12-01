#include "ghidra.h"
extern u16 FAR g_8516;


bool FN x_0000_0838(undefined2 param_1,undefined2 param_2)
{
  int iVar1;
  bool bVar2;
  
  bVar2 = g_8516 != 0x20;
  if (bVar2) {
    iVar1 = g_8516 * 4;
    *((undefined2 FAR*)MK_DG(iVar1 + -0x6be6)) = param_2;
    *((undefined2 FAR*)MK_DG(iVar1 + -0x6be8)) = param_1;
    g_8516 = g_8516 + 1;
  }
  return !bVar2;
}

