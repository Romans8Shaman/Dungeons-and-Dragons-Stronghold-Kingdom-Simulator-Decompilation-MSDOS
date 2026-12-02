/* sks: ret=void near=0 */
/* r15: hand-written (the r7 C hard-coded the flat segment 0x1703 and mixed it into the
   returned far pointer). Loads entry n of the far-pointer table in s_0703 into g_07a2 (far) and
   starts it playing. */
#include "ghidra.h"
extern char FAR s_0703[];
extern u8 FAR * FAR g_07a2;
extern u8 FAR g_07a9;
extern u8 FAR g_07ab;
extern u8 FAR g_07ac;
extern u8 FAR g_07b5;
extern u8 FAR g_2a4e;
extern char FAR g_07d6[];
extern int FN f_0000_2747();
extern int FN f_12a6_00a7();
extern int FN f_12a6_00ac();
extern int FN f_12a6_00b1();
extern int FN f_12a6_00c5();
extern int FN f_12a6_00de();
extern int FN f_1337_0070();
extern u8 FAR * FN f_1337_007f();

void FN x_2ad5_0648(u8 n, int mode)
{
  if (g_07ac == 0 || g_07ab == 0) return;
  if (g_07b5 != n && mode == 1 && f_12a6_00b1() == 1) return;
  while (mode == 2 && f_12a6_00b1() == 1) ;
  f_12a6_00de();
  g_2a4e = 1;
  g_07a9 = 1;
  if (g_07a2 != 0) f_1337_0070(g_07a2);
  g_07a2 = 0;
  g_07a2 = f_1337_007f(((u8 FAR* FAR*)s_0703)[n]);
  g_2a4e = 0;
  if (g_07a2 == 0) return;
  g_07a9 = 0;
  if ((u8)f_12a6_00a7(g_07a2 + 0xd, *(u16 FAR*)(g_07a2 + 5), 0) != 0) {
    f_12a6_00ac(100, 0);
    f_12a6_00c5(0);
  } else {
    f_0000_2747((char FAR*)g_07d6);
  }
  g_07b5 = n;
}
