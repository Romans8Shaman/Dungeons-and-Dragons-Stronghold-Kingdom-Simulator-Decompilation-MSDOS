/* sks: ret=void near=0 args=--budget 2000000 */
/* r16z: copy n bytes (n = 0 means 65536, as LOOP does) from s to d, but a zero source byte
   leaves the destination byte as it was (d still advances). */
#include "ghidra.h"
void FN x_038e_01a6(u8 FAR *d, u8 FAR *s, u16 n)
{
  u8 c;
  do {
    c = *s++;
    if (c) *d = c;
    d++;
  } while (--n);
}
