#include "ghidra.h"
extern char FAR g_240d[];
extern s8 FAR g_7144;
extern s8 FAR g_899c;
extern u16 FAR g_89ad;
extern u16 FAR g_89af;
extern u16 FAR g_89b1;
extern u16 FAR g_89b3;
extern u16 FAR g_89b5;
extern u16 FAR g_89b7;
extern int FN f_12bb_002f();
extern int FN f_12d3_0034();


void FN x_4f37_01af(void)
{
  char cVar1;
  
  cVar1 = f_12bb_002f();
  if ((cVar1 == '\0') || (g_7144 != '\0')) {
    f_12d3_0034(g_89ad,g_89af,0xdf,8,0x44a,DGSEG
                        ,0x10,0);
  }
  else if (g_899c == '\0') {
    f_12d3_0034(g_89b5,g_89b7,0xdf,8,0x44a,DGSEG
                        ,0x10,0);
  }
  else {
    f_12d3_0034(g_89b1,g_89b3,0xdf,8,0x44a,DGSEG
                        ,0x10,0);
  }
  return;
}

