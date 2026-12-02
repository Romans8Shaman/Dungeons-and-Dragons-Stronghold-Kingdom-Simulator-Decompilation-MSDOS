/* sks: ret=dxax near=0 */
/* r16: returns its far string argument (DX:AX). Appends a backslash to a path
   unless it already ends in one (an empty path gets one). */
#include "ghidra.h"
extern int FN f_0000_2d9b();
char FAR * FN x_2463_0132(char FAR *path)
{
  int n = f_0000_2d9b(path);
  /* two separate byte stores (a merged word store would differ at offset 0xffff) */
  if (n == 0 || path[n - 1] != '\\') { ((volatile char FAR*)path)[n] = '\\'; ((volatile char FAR*)path)[n + 1] = 0; }
  return path;
}
