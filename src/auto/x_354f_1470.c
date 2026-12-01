#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern char FAR g_240d[];
extern char FAR g_27e4[];
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern int FN f_12c4_002f();
extern int FN f_354f_144e();


void FN x_354f_1470(void)
{
  f_354f_144e();
  g_042c = 0x1d;
  g_042e = 0xb7;
  f_12c4_002f((char FAR*)g_27e4,DGSEG,g_8a25,
                      g_8a27,0xcf,0xf);
  return;
}

