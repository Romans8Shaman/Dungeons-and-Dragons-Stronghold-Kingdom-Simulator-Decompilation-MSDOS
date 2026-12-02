/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern int FN f_0000_2d31();          /* strcpy */
extern int FN f_0000_0e30();          /* toupper */

char FAR * FN x_3247_1c79(char FAR *dst, char FAR *src)
{
  f_0000_2d31(dst, src);
  *dst = (char)f_0000_0e30((int)*dst);
  return dst;
}
