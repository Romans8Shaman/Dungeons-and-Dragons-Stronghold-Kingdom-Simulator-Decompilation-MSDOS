/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u16 FN f_0000_2d9b();     /* strlen */
extern int FN f_0000_2d31();     /* strcpy */

/* copy comma-separated field n of src into dst; whole src if there is no such field */
char FAR * FN x_52b3_02db(u8 n, char FAR *dst, char FAR *src)
{
  u8 cnt = 0, found = 0;
  u16 i;
  for (i = 0; f_0000_2d9b(src) > i; i++) {
    if (src[i] == ',') {
      cnt++;
      if (found) break;
    } else if (cnt == n) {
      *dst = src[i];
      dst++;
      found = 1;
    }
  }
  if (!found) { f_0000_2d31(dst, src); return dst; }
  *dst = 0;
  return dst;
}
