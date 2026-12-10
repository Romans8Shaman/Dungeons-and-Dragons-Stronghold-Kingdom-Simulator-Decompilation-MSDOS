/* sks: ret=void near=0 */
/* Mandate run (2026-12-09): auto C with one faithfulness fix -- the g_04e4 test is signed in the original (cmp word es:[0x4e4],0; jl skip), so the unsigned comparison (always false, the W124 that parked it) is cast to s16. */
#include "ghidra.h"
extern u16 FAR g_0432;
extern u16 FAR g_04e4;
extern u8 FAR g_07ac;
extern u16 FAR g_07ba;
extern u16 FAR g_07bc;
extern u16 FAR g_07c2;
extern u16 FAR g_07c4;
extern char FAR g_240d[];
extern u16 FAR g_898e;
extern int FN f_0000_0295();
extern int FN f_0000_044f();
extern int FN f_0000_069f();
extern int FN f_0000_08fd();
extern int FN f_0000_2747();
extern int FN f_12a6_002f();
extern int FN f_12a6_0034();
extern int FN f_12a6_0057();
extern int FN f_12a6_00de();
extern int FN f_12e3_0039();
extern int FN f_1337_002f();


void FN x_220a_0000(int param_1)
{
  if ((param_1 != 0) && (param_1 < 0x80)) {
    f_0000_2747(0x3ef,DGSEG,param_1);
    f_12a6_0057();
  }
  f_12a6_002f(3);
  if (param_1 < 0x80) {
    if (param_1 != 0) {
      f_0000_2747(0x3ff,DGSEG,g_898e,param_1);
    }
  }
  else {
    f_0000_2747(0x3fb,DGSEG,*((undefined2 FAR*)MK_DG(param_1 * 4 + 0x13e)),
                  *((undefined2 FAR*)MK_DG(param_1 * 4 + 0x140)));
  }
  if (g_0432 != 0) {
    f_12a6_0034();
  }
  if (g_07ac != '\0') {
    f_12a6_00de();
  }
  if (g_07c2 != 0 || g_07c4 != 0) {
    f_0000_0295(g_07c4);
  }
  if (g_07ba != 0 || g_07bc != 0) {
    f_0000_0295(g_07bc);
  }
  if (-1 < (s16)g_04e4) {
    f_1337_002f(g_04e4);
  }
  f_0000_044f();
  f_0000_069f();
  f_12e3_0039(0x8c28,DGSEG);
  if (param_1 == 0) {
    f_0000_08fd(0);
  }
  else {
    f_0000_08fd(0x80);
  }
  return;
}

