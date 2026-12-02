/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern char FAR * __near g_1d05;   /* DS-relative: ES stays as the callees leave it (r16z) */
extern int FN f_0000_2d9b();          /* strlen */
extern char FAR * FN f_1337_0048();   /* realloc-style */
extern int FN f_0000_2d31();          /* strcpy */
extern int FN f_0000_0e30();          /* toupper */

/* keep a private copy of string s in g_1d05 with its first letter upper-cased */
char FAR * FN x_3247_1c16(char FAR *s)
{
  g_1d05 = f_1337_0048(g_1d05, f_0000_2d9b(s) + 1, 0);
  f_0000_2d31(g_1d05, s);
  *g_1d05 = (char)f_0000_0e30((int)*g_1d05);
  return g_1d05;
}
