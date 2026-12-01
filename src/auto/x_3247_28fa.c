#include "ghidra.h"
extern s8 FAR g_896e;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern s8 FAR g_8ffe;


void FN x_3247_28fa(void)
{
  if (g_896e < g_8ffe) {
    g_897e = *(undefined2 FAR*)((uint)g_896e * 0x34 + 0x26);
    g_897c = *(int FAR*)((uint)g_896e * 0x34 + 0x28) + -0x10;
  }
  return;
}

