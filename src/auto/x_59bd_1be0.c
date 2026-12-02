#include "ghidra.h"
extern u16 FAR g_0430;
extern char FAR g_240d[];
extern u8 FAR g_78e1;
extern u8 FAR g_8980;
extern int FN f_12bb_0043();
extern int FN f_12bb_0048();
extern int FN f_12de_0020();
extern int FN f_12de_0025();


void FN x_59bd_1be0(uint param_1)
{
  bool bVar1;
  
  bVar1 = g_78e1 == '\0';
  if (bVar1) {
    f_12de_0020(0x44a,DGSEG);
  }
  g_0430 = 0xa000;
  if (g_8980 == param_1) {
    f_12bb_0043(*((undefined1 FAR*)MK_DG(g_8980 + 0x9082)),0xa000);
  }
  f_12bb_0048(param_1,0xa000);
  if (bVar1) {
    f_12de_0025(0x44a,DGSEG);
  }
  return;
}

