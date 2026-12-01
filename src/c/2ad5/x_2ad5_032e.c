#include "ghidra.h"
extern s8 FAR g_07a7;
extern s8 FAR g_7144;
extern int FN f_2ad5_026f();


void FN x_2ad5_032e(void)
{
  if (g_7144 == '\0') {
    f_2ad5_026f(1);
    g_07a7 = 0xff;
  }
  return;
}

