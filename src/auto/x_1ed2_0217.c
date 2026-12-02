#include "ghidra.h"
extern char FAR s_06b3[];
#define MK_S06b3(x) ((void FAR*)(s_06b3 + (u16)(x)))
extern u8 FAR g_896d;
extern u16 FAR g_897c;
extern u16 FAR g_897e;


void FN x_1ed2_0217(void)
{
  g_897e = (uint)g_896d * 0x34 + 0x26;
  g_897c = *((int FAR*)MK_S06b3(((uint)g_896d * 0x34 + 0x1a) * 2 + 0x34c)) + -0xf;
  return;
}

