#include "ghidra.h"
extern char FAR g_240d[];
extern char FAR g_6f42[];
extern s8 FAR g_899b;
extern s8 FAR g_899c;
extern int FN f_12bb_002f();
extern int FN f_12c4_003e();
extern int FN f_12ef_0048();
extern int FN f_12f8_002a();
extern int FN f_1322_0093();
extern int FN f_1391_0039();
extern int FN f_1391_0052();


void FN x_59bd_1847(void)
{
  char cVar1;
  
  g_899b = '\x01' - (g_899b != '\0');
  g_899c = g_899b;
  f_1391_0039();
  cVar1 = f_12bb_002f();
  if (cVar1 == '\0') {
    g_899c = '\x01';
    f_12c4_003e((char FAR*)g_6f42,
                        DGSEG);
    f_12f8_002a();
  }
  else {
    f_1322_0093();
    f_12ef_0048();
    if (g_899c != '\0') {
      f_12f8_002a();
    }
    f_1391_0052();
  }
  return;
}

