#include "ghidra.h"
extern u16 FAR g_0466;
extern char FAR g_240d[];
extern s8 FAR g_78e1;
extern u16 FAR g_8ff7;
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_12de_0043();
extern int FN f_12ef_003e();
extern int FN f_2d89_08ee();


void FN x_2d89_1abd(void)
{
  bool bVar1;
  
  g_0466 = g_8ff7;
  bVar1 = g_78e1 == '\0';
  if (bVar1) {
    f_12de_0020(0x45e,(char FAR*)g_240d + 3);
  }
  f_2d89_08ee();
  if (bVar1) {
    f_12de_0025(0x45e,(char FAR*)g_240d + 3);
  }
  f_12ef_003e(0x45e,(char FAR*)g_240d + 3);
  if (bVar1) {
    f_12de_0043();
  }
  g_0466 = 0xa000;
  return;
}

