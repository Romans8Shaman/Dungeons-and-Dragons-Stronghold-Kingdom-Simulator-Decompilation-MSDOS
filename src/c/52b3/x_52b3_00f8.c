#include "ghidra.h"
extern char FAR g_240d[];
extern u16 FAR g_89a9;
extern u16 FAR g_89ab;
extern u16 FAR g_89cd;
extern u16 FAR g_89cf;
extern int FN f_12d3_002a();
extern int FN f_12d3_002f();


void FN x_52b3_00f8(void)
{
  f_12d3_002f(g_89cd,g_89cf,0,0,0x5ce5,DGSEG,0);
  f_12d3_002a(g_89a9,g_89ab,0xadf,0xa000);
  return;
}

