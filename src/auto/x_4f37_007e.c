#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern s8 FAR g_0439;
extern char FAR g_240d[];
extern char FAR g_5cf2[];
extern char FAR g_5cf8[];
extern s8 FAR g_899c;
extern u16 FAR g_8a19;
extern u16 FAR g_8a1b;
extern u16 FAR g_8a1d;
extern u16 FAR g_8a1f;
extern u16 FAR g_926c;
extern u16 FAR g_926e;
extern u16 FAR g_9270;
extern u16 FAR g_9272;
extern int FN f_12c4_0057();
extern int FN f_12d3_0034();
extern int FN f_1322_0057();


void FN x_4f37_007e(void)
{
  char cVar1;
  
  g_0430 = 0xa000;
  if ((g_0439 == '\0') ||
     ((cVar1 = f_1322_0057(), cVar1 != '\0' && (g_899c == '\0')))) {
    f_12d3_0034(g_926c,g_926e,0xeb,0x74,0x44a,
                        DGSEG,0x10,0);
    g_042e = 0x76;
    g_042c = 0xf0;
    f_12c4_0057((char FAR*)g_5cf2,DGSEG,g_8a1d,
                        g_8a1f,0x13f,0xe0);
    return;
  }
  f_12d3_0034(g_9270,g_9272,0xeb,0x74,0x44a,
                      DGSEG,0x10,0);
  g_042e = 0x76;
  g_042c = 0xf1;
  f_12c4_0057((char FAR*)g_5cf8,DGSEG,g_8a19,
                      g_8a1b,0x13f,0xe0);
  return;
}

