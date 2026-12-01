#include "ghidra.h"
extern char FAR g_2419[];
extern int FN f_0000_2225();


void FN x_375a_004e(int param_1)
{
  if (*(int FAR*)((char FAR*)g_2419 + 7 + param_1 * 2) != -1) {
    f_0000_2225(*(undefined2 FAR*)((char FAR*)g_2419 + 7 + param_1 * 2));
  }
  ((char FAR*)g_2419 + 7 + param_1 * 2)[0] = -1;
  ((char FAR*)g_2419 + 7 + param_1 * 2)[1] = -1;
  return;
}

