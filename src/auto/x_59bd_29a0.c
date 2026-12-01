#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern s8 FAR g_8ffe;
extern int FN f_59bd_063f();


void FN x_59bd_29a0(void)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < (int)(uint)g_8ffe; iVar1 = iVar1 + 1) {
    if (*((char FAR*)MK_S0726(iVar1 * 0x34 + 0x2f)) != '\0') {
      f_59bd_063f(0,0,iVar1 * 0x34,0x1726);
    }
  }
  return;
}

