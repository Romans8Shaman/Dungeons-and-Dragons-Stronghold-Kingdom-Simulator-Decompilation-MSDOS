/* sks: ret=dxax near=0 */
/* r16: returns the far pointer DGROUP:8bb1 (DX:AX). Builds a path in the buffer at
   DGROUP:8bb1: copy a, cut after the last backslash, then append b. */
#include "ghidra.h"
extern char FAR g_8bb1[];
extern int FN f_0000_2cc2();
extern int FN f_0000_2d31();
extern int FN f_0000_2d9b();
char FAR * FN x_2463_009a(char FAR *a, char FAR *b)
{
  int i;
  f_0000_2d31((char FAR*)g_8bb1, a);
  for (i = f_0000_2d9b((char FAR*)g_8bb1); i > 0 && g_8bb1[i - 1] != '\\'; i--) ;
  g_8bb1[i] = 0;
  f_0000_2cc2((char FAR*)g_8bb1, b);
  return g_8bb1;
}
