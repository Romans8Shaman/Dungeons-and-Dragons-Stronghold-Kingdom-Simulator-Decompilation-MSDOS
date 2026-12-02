#include "ghidra.h"
extern char FAR g_240d[];
extern u8 FAR g_893c;
extern u8 FAR g_8948;
extern u8 FAR g_8954;
extern u8 FAR g_8960;
extern int FN f_0000_261e();


void FN x_59bd_1a4c(void)
{
  f_0000_261e((undefined1 FAR*)&g_8960,DGSEG,0x6e08,
                DGSEG,0xc);
  f_0000_261e((undefined1 FAR*)&g_8954,DGSEG,0x6e14,
                DGSEG,0xc);
  f_0000_261e((undefined1 FAR*)&g_8948,DGSEG,0x6e20,
                DGSEG,0xc);
  f_0000_261e((undefined1 FAR*)&g_893c,DGSEG,0x6e2c,
                DGSEG,0xc);
  return;
}

