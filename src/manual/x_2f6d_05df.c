/* sks: ret=void near=0 */
/* r15: the r7 C hard-coded the flat-image segment 0x17f8; in the real EXE it is the relocated segment of s_07f8 (found by the DOSBox village-screen bisect). */
#include "ghidra.h"
#define SEGOF(s) ((u16)((u32)(void FAR*)(s) >> 16))
extern char FAR s_07f8[];
#define MK_S07f8(x) ((void FAR*)(s_07f8 + (u16)(x)))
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
      f_0000_261e(0x9074,DGSEG,0x86e,
                    DGSEG,0x13);
      g_0883 = g_0881;
      return;
    }
    if ((*((int FAR*)MK_S07f8(uVar1 * 0x13)) == g_899f) && (*((int FAR*)MK_S07f8(uVar1 * 0x13 + 2)) == g_899d))
    break;
    uVar1 = uVar1 + 1;
  }
  f_0000_261e(0x9074,DGSEG,uVar1 * 0x13,SEGOF(s_07f8),0x13);
  g_0883 = uVar1;
  return;
}

