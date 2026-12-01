#include "ghidra.h"
extern s8 FAR g_07eb;
extern s8 FAR g_8ffe;
extern s8 FAR g_9096;
extern int FN f_0000_2642();


void FN x_3247_0b05(void)
{
  if (g_9096 == '\0') {
    g_8ffe = 0;
    f_0000_2642(0x8fa,0x1726,0x41a,0);
    f_0000_2642(0x4e0,0x1726,0x41a,0);
  }
  g_07eb = 1;
  return;
}

