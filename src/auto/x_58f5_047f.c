#include "ghidra.h"
extern s8 FAR g_8bae;
extern s8 FAR g_8baf;
extern int FN f_12a6_0020();
extern int FN f_12a6_0061();
extern int FN f_12bb_007a();


void FN x_58f5_047f(void)
{
  char cVar1;
  int iVar2;
  bool local_3;
  
  do {
    cVar1 = f_12a6_0061();
    if (cVar1 != '\0') {
      f_12bb_007a();
    }
    iVar2 = f_12a6_0020();
    local_3 = iVar2 != 0 || cVar1 != '\0';
  } while (local_3);
  g_8baf = 0;
  g_8bae = 0;
  return;
}

