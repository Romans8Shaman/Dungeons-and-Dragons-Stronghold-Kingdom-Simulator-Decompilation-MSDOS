#include "ghidra.h"
extern u16 FAR g_91df;
extern int FN f_456d_29a2();


void FN x_456d_2b82(void)
{
  int iVar1;
  
  iVar1 = g_91df;
  while (iVar1 = iVar1 + -1, -1 < iVar1) {
    f_456d_29a2(iVar1);
  }
  return;
}

