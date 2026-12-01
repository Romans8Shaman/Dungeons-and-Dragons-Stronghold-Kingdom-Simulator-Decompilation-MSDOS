#include "ghidra.h"
extern s8 FAR g_0439;
extern char FAR g_240d[];
extern char FAR g_5d05[];
extern char FAR g_5d2f[];
extern char FAR g_5d82[];
extern s8 FAR g_899c;
extern int FN f_12c4_005c();
extern int FN f_1322_0057();
extern int FN f_4f37_007e();


void FN x_4f37_03d3(void)
{
  char cVar1;
  
  cVar1 = f_1322_0057();
  if ((cVar1 == '\0') || (g_899c != '\0')) {
    g_0439 = '\x01' - (g_0439 != '\0');
    if (g_0439 == '\0') {
      f_12c4_005c((char FAR*)g_5d82,
                          DGSEG,0xa000);
    }
    else {
      f_12c4_005c((char FAR*)g_5d2f,
                          DGSEG,0xa000);
    }
    f_4f37_007e();
  }
  else {
    f_12c4_005c((char FAR*)g_5d05,
                        DGSEG,0xa000);
    g_0439 = '\0';
  }
  return;
}

