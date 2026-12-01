#include "ghidra.h"
extern char FAR s_0ef4[];
#define MK_S0ef4(x) ((void FAR*)(s_0ef4 + (u16)(x)))
extern char FAR g_1eec[];
extern int FN f_0000_2666();


void FN x_375a_0a6a(void)
{
  int iVar1;
  
  f_0000_2666(0x880,(char FAR*)g_1eec + 8,0,0x220);
  for (iVar1 = 0; iVar1 < 0x220; iVar1 = iVar1 + 1) {
    *((undefined2 FAR*)MK_S0ef4(iVar1 * 4 + 0xaa2)) = 0x7fff;
    *((undefined2 FAR*)MK_S0ef4(iVar1 * 4 + 0xaa0)) = 0xffff;
  }
  return;
}

