#include "ghidra.h"
extern u32 FAR g_015b;
extern s8 FAR g_0844;
extern s8 FAR g_9000;
extern u16 FAR g_9006;
extern u16 FAR g_9008;
extern u16 FAR g_901b;
extern u16 FAR g_901d;
extern int FN f_12d3_002a();


void FN x_2d89_0000(void)
{
  if (g_0844 == '\0') {
    g_9008 = ((undefined2 FAR*)g_015b)[1];
    g_9006 = *g_015b;
    if (5 < g_9000) {
      g_9000 = 0;
    }
    f_12d3_002a(((undefined2 FAR*)&g_901b)[(uint)g_9000 * 2],
                        ((undefined2 FAR*)&g_901d)[(uint)g_9000 * 2],0xdb93,0xa000);
    g_9000 = g_9000 + 1;
  }
  return;
}

