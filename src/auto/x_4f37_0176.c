#include "ghidra.h"
extern char FAR g_240d[];
extern u16 FAR g_89ad;
extern u16 FAR g_89af;
extern int FN f_12d3_0034();
extern int FN f_4f37_0000();
extern int FN f_4f37_01af();


void FN x_4f37_0176(void)
{
  f_12d3_0034(g_89ad,g_89af,0xdf,8,0x44a,DGSEG,
                      0x10,0);
  f_4f37_0000(3);
  f_4f37_01af();
  return;
}

