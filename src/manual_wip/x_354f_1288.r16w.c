/* sks: ret=void near=0 */
/* r16w: release a table of n far pointers: for each non-null entry that differs from the far
   pointer at DGROUP 0x26a9 (f_0000_2d01 = RTL compare, non-zero = different), free it with
   f_1337_0070; then clear the entry. */
#include "ghidra.h"
extern void FAR * FAR g_26a9;
extern int FN f_0000_2d01();
extern void FN f_1337_0070();
void FN x_354f_1288(void FAR * FAR *p, u16 n)
{
  u16 i;
  for (i = 0; i < n; i++) {
    if (p[i] != 0 && f_0000_2d01(p[i], g_26a9)) f_1337_0070(p[i]);
    p[i] = 0;
  }
}
