#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_896e;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern u8 FAR g_8ffe;


void FN x_3247_28fa(void)
{
  if (g_896e < g_8ffe) {
    g_897e = *((undefined2 FAR*)MK_S0726((uint)g_896e * 0x34 + 0x26));
    g_897c = *((int FAR*)MK_S0726((uint)g_896e * 0x34 + 0x28)) + -0x10;
  }
  return;
}

