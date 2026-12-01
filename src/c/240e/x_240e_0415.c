#include "ghidra.h"
extern s8 FAR g_8bae;
extern s8 FAR g_8baf;
extern int FN f_12a6_002a();


uint FN x_240e_0415(void)
{
  uint uVar1;
  
  uVar1 = f_12a6_002a();
  if ((uVar1 & 2) != 0) {
    g_8baf = 1;
  }
  if ((uVar1 & 4) != 0) {
    g_8bae = 1;
  }
  return uVar1 & 1;
}

