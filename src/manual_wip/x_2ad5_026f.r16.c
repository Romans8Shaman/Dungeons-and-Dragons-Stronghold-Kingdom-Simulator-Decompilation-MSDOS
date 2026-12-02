/* sks: ret=al near=0 */
/* r16: releases the two pending input buffers (far g_079e for device 1 when g_07ad is on
   and g_07a8 off; far g_07a2 for device 2 when g_07ac is on and g_07a9 off) with f_1337_0070,
   unless `force` is 0 and the device is still busy. Returns 1 if anything was released.
   The result flag lives on the stack at [bp-1] as in the original (callees here can unwind). */
#include "ghidra.h"
extern void FAR * FAR g_079e;
extern void FAR * FAR g_07a2;
extern u8 FAR g_07a8;
extern u8 FAR g_07a9;
extern u8 FAR g_07ac;
extern u8 FAR g_07ad;
extern int FN f_12a6_00b1();
extern u8 FN f_12a6_00bb();
extern void FN f_12a6_00de();
extern void FN f_12a6_00e3();
extern void FN f_1337_0070();
u8 FN x_2ad5_026f(char force)
{
  volatile u8 done = 0;
  if (g_07ad && g_079e && (force || !f_12a6_00bb()) && !g_07a8) {
    if (f_12a6_00bb()) f_12a6_00e3();
    f_1337_0070(g_079e);
    g_079e = 0;
    done = 1;
  }
  if (g_07ac && g_07a2 && !g_07a9) {
    if (!force && f_12a6_00b1() == 1) return done;
    if (f_12a6_00b1() == 1) f_12a6_00de();
    f_1337_0070(g_07a2);
    g_07a2 = 0;
    done = 1;
  }
  return done;
}
