#include "ghidra.h"
extern char FAR g_240d[];
extern u16 FAR g_90a3;
extern u16 FAR g_90a5;
extern int FN f_12d3_0034();
extern int FN f_1342_0043();


void FN x_354f_0533(void)
{
  f_1342_0043();
  f_12d3_0034(g_90a3,g_90a5,0,0,0x44a,(char FAR*)g_240d + 3,0x10
                      ,0);
  return;
}

