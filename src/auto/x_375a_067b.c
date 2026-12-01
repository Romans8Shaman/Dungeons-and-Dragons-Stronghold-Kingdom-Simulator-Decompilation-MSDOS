#include "ghidra.h"
extern char FAR s_0ef4[];
#define MK_S0ef4(x) ((void FAR*)(s_0ef4 + (u16)(x)))
extern char FAR g_2419[];
extern u16 FAR g_2a4f;
extern u16 FAR g_2a51;
extern u16 FAR g_2a53;
extern u16 FAR g_2a55;
extern int FN f_0000_0c57();


void FN x_375a_067b(int param_1,uint param_2,uint param_3)
{
  uint uVar1;
  
  if (param_1 == 0) {
    uVar1 = g_2a55 + g_2a51 + (uint)CARRY2(g_2a53,g_2a4f);
    if ((uVar1 <= param_3) && ((uVar1 != param_3 || (g_2a53 + g_2a4f <= param_2)))) {
      f_0000_0c57((*(u8 FAR*)MK_FP(0x0ef4,0x2420)),param_2,param_3,0);
    }
  }
  else {
    f_0000_0c57(*(undefined2 FAR*)((char FAR*)g_2419 + 7 + param_1 * 2),param_2,param_3,0)
    ;
  }
  *((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1322)) = param_3;
  *((uint FAR*)MK_S0ef4(param_1 * 4 + 0x1320)) = param_2;
  return;
}

