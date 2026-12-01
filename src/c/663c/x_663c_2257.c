#include "ghidra.h"
extern char FAR g_78b2[];
extern char FAR g_78c6[];


char * FN x_663c_2257(int param_1)
{
  char NP *pcVar1;
  
  if (param_1 < 1) {
    pcVar1 = (char FAR*)g_78b2;
  }
  else {
    pcVar1 = (char FAR*)g_78c6;
  }
  return pcVar1;
}

