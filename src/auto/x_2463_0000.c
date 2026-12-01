#include "ghidra.h"
extern char FAR g_240d[];
extern s8 FAR g_7144;
extern u16 FAR g_89cd;
extern u16 FAR g_89cf;
extern u16 FAR g_89f1;
extern u16 FAR g_89f3;
extern s8 FAR g_9016;
extern u16 FAR g_909f;
extern u16 FAR g_90a1;
extern u16 FAR g_90a3;
extern u16 FAR g_90a5;
extern int FN f_12d3_002a();
extern int FN f_12d3_0034();


void FN x_2463_0000(void)
{
  f_12d3_002a(g_89cd,g_89cf,0,0xa000);
  f_12d3_002a(g_909f,g_90a1,0x9af,0xa000);
  f_12d3_0034(g_90a3,g_90a5,0,0,0x44a,(char FAR*)g_240d + 3,0x10
                      ,0);
  if (g_7144 == '\0') {
    f_12d3_002a(g_89f1,g_89f3,0xc51d,0xa000);
    g_9016 = 0;
  }
  return;
}

