/* sks: ret=void near=0 args=--budget 2000000 */
/* r16: copies n bytes from src to dst, but leaves the destination byte unchanged where the
   source byte is 0 (it still advances). n == 0 means 65536 (LOOP semantics of the original). */
#include "ghidra.h"
void FN x_038e_01a6(u8 FAR *dst, u8 FAR *src, uint n)
{
  u8 c;
  do {
    c = *src++;
    if (c) *dst = c;
    dst++;
  } while (--n);
}
