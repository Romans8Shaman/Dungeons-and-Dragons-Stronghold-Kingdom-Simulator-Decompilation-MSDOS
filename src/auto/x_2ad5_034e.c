#include "ghidra.h"
extern u8 FAR g_07ac;
extern u8 FAR g_07ad;
extern int FN f_12a6_00b1();
extern int FN f_12a6_00bb();


undefined2 FN x_2ad5_034e(void)
{
  char cVar1;
  int iVar2;
  
  if (g_07ad != '\0') {
    cVar1 = f_12a6_00bb();
    if (cVar1 != '\0') {
      return 1;
    }
  }
  if ((g_07ac == '\0') || (iVar2 = f_12a6_00b1(), iVar2 != 1)) {
    return 0;
  }
  return 1;
}

