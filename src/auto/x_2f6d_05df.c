#include "ghidra.h"
extern u16 FAR g_086e;
extern u16 FAR g_0870;
extern u16 FAR g_0881;
extern u16 FAR g_0883;
extern char FAR g_240d[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern int FN f_0000_261e();


void FN x_2f6d_05df(void)
{
  uint uVar1;
  
  uVar1 = 0;
  while( true ) {
    if (g_0881 <= uVar1) {
      g_086e = g_899f;
      g_0870 = g_899d;
      f_0000_261e(0x9074,(char FAR*)g_240d + 3,0x86e,
                    (char FAR*)g_240d + 3,0x13);
      g_0883 = g_0881;
      return;
    }
    if ((*((int FAR*)MK_DG(uVar1 * 0x13)) == g_899f) && (*((int FAR*)MK_DG(uVar1 * 0x13 + 2)) == g_899d))
    break;
    uVar1 = uVar1 + 1;
  }
  f_0000_261e(0x9074,(char FAR*)g_240d + 3,uVar1 * 0x13,0x17f8,0x13);
  g_0883 = uVar1;
  return;
}

