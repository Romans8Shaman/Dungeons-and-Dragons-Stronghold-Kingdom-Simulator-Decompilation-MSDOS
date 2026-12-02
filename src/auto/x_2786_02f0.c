#include "ghidra.h"
extern u8 FAR g_899c;
extern int FN f_130c_0020();
extern int FN f_130c_0025();
extern int FN f_1315_0075();


void FN x_2786_02f0(void)
{
  if (g_899c == '\0') {
    f_130c_0025();
  }
  else {
    f_130c_0020();
  }
  f_1315_0075();
  return;
}

