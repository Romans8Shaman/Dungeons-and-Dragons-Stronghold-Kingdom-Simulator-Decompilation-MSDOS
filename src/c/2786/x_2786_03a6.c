/* sks: ret=void near=0 */
/* r16z: show two full-screen images. p = f_1337_0043(0xfa0f) (allocate), s = segment of
   f_12cb_0025(p). If g_899c: g_0448 = rm_get_si(); f_12de_0020(&g_0440); f_130c_0020(); f_12de_0025(&g_0440);
   f_2786_0313(&g_0440); f_12de_0043(); g_0448 = 0xa000. Then unless (g_899c and f_12bb_002f()):
   the same with g_0466/g_045e and f_130c_0025. Finally f_1337_0070(p) (free) and f_1315_0075(). */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR g_899c;
extern volatile u16 FAR g_0448;
extern volatile u16 FAR g_0466;
extern char FAR g_0440[];
extern char FAR g_045e[];
extern void FAR * FN f_1337_0043();
extern u32 FN f_12cb_0025();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_12de_0043();
extern int FN f_130c_0020();
extern int FN f_130c_0025();
extern u8 FN f_12bb_002f();
extern int FN f_1337_0070();
extern int FN f_1315_0075();
extern int FN f_2786_0313();
void FN x_2786_03a6(void)
{
  void FAR * volatile p;
  rm_save_si();
  p = f_1337_0043(0xfa0fUL);
  rm_set_si((u16)(f_12cb_0025(p) >> 16));   /* s lives in SI as in the original */
  if (g_899c != 0) {
    g_0448 = rm_get_si();
    f_12de_0020((char FAR*)g_0440);
    f_130c_0020();
    f_12de_0025((char FAR*)g_0440);
    f_2786_0313((char FAR*)g_0440);
    f_12de_0043();
    g_0448 = 0xa000;
  }
  if (g_899c == 0 || f_12bb_002f() == 0) {
    g_0466 = rm_get_si();
    f_12de_0020((char FAR*)g_045e);
    f_130c_0025();
    f_12de_0025((char FAR*)g_045e);
    f_2786_0313((char FAR*)g_045e);
    f_12de_0043();
    g_0466 = 0xa000;
  }
  f_1337_0070(p);
  f_1315_0075();
  rm_rest_si();
}
