/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern char FAR * FN f_1356_0043();   /* format a long into dst */
extern u16 FN f_0000_2d9b();          /* strlen */

/* number to text; values of 1,000,000 or more are shown in thousands with a K suffix */
char FAR * FN x_52b3_065c(char FAR *dst, s32 n)
{
  u16 len;
  if (n < 1000000L) return f_1356_0043(dst, n);
  f_1356_0043(dst, n / 1000L);
  len = f_0000_2d9b(dst);
  dst[len] = 'K';
  dst[len + 1] = 0;
  return dst;
}
