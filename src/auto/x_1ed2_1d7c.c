#include "ghidra.h"
extern char FAR g_1bea[];
extern char FAR g_1c05[];
extern char FAR g_22a3[];
extern int FN f_12a6_0020();
extern int FN f_12a6_0061();
extern int FN f_12f8_003e();


char * FN x_1ed2_1d7c(void)
{
  char cVar1;
  uint uVar2;
  char NP *pcVar3;
  
  uVar2 = f_12a6_0020();
  if ((uVar2 & 1) == 0) {
    if ((uVar2 & 2) == 0) {
      cVar1 = f_12a6_0061();
      if (cVar1 != '\0') {
        pcVar3 = (char FAR*)func_0x0003f7ff((char FAR*)g_22a3 + 3);
        if (pcVar3 == ((char FAR*)MK_DG(0x11b))) {
          return ((char FAR*)MK_DG(0x102));
        }
        if (pcVar3 == (char FAR*)g_1c05 + 8) {
          return (char FAR*)g_1bea + 0x17;
        }
      }
      f_12f8_003e();
      pcVar3 = ((char FAR*)MK_DG(0x0));
    }
    else {
      pcVar3 = ((char FAR*)MK_DG(0x2));
    }
  }
  else {
    pcVar3 = ((char FAR*)MK_DG(0x1));
  }
  return pcVar3;
}

