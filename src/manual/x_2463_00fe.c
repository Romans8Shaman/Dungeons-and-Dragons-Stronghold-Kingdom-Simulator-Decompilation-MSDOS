/* sks: ret=dxax near=0 */
/* r16: returns its far string argument (DX:AX), not just the offset.
   Drops a trailing backslash from a path longer than 3 characters. */
#include "ghidra.h"
extern int FN f_0000_2d9b();
char FAR * FN x_2463_00fe(char FAR *path)
{
  int n = f_0000_2d9b(path);
  if (n > 3 && path[n - 1] == '\\') path[n - 1] = 0;
  return path;
}
