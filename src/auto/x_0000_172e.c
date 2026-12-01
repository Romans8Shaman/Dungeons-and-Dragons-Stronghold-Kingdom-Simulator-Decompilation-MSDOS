#include "ghidra.h"
extern char FAR g_240d[];
extern int __near __cdecl n_15fa();
extern int __near __cdecl n_165d();


void FN x_0000_172e(undefined2 param_1,int param_2)
{
  (*(u8 FAR*)MK_FP(0x0000,0x15f4)) = (char FAR*)g_240d + 3;
  if (param_2 != 0) {
    if (param_2 == (*(u8 FAR*)MK_FP(0x0000,0x15f0))) {
      n_15fa();
    }
    else {
      n_165d();
    }
  }
  return;
}

