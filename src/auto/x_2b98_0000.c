#include "ghidra.h"
extern char FAR g_23fc[];
extern u8 FAR g_8ffe;
extern u8 FAR g_91d6;
extern u8 FAR g_9202;


char * FN x_2b98_0000(void)
{
  char NP *pcVar1;
  
  if (((g_8ffe == '\0') && (g_91d6 == '\0')) && (g_9202 == '\0')) {
    pcVar1 = (char FAR*)g_23fc + 4;
  }
  else {
    pcVar1 = (char FAR*)g_23fc + 5;
  }
  return pcVar1;
}

