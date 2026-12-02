/* sks: ret=al near=0 */
/* r16w/x: try f_2f6d_027d(*p, b, c, d). With bit 0 of c clear, return its AL. Otherwise step
   *p by the signed DGROUP byte at 0x885+c until f_2f6d_027d succeeds (return 1, *p unchanged) or
   f_1379_0043 of the new value differs from f_1379_0043(*p) (store it in *p, return 0).
   The c/d words are pushed from AX after a byte load, so their high byte is 0 on the first try and the
   high byte of the last f_1379_0043 result after that; this is reproduced in hi. */
#include "ghidra.h"
extern u8 FN f_2f6d_027d();
extern int FN f_1379_0043();
u8 FN x_2f6d_23ab(int FAR *p, int b, int cc, int dd)
{
  u8 c = (u8)cc, d = (u8)dd;
  u16 hi = 0;
  int v;
  if ((c & 1) == 0) return f_2f6d_027d(*p, b, c, d);
  v = *p;
  for (;;) {
    int r1, r2;
    if (f_2f6d_027d(*p, b, hi | c, hi | d)) return 1;
    v += (signed char)*(u8 FAR*)MK_DG(c + 0x885);
    r1 = f_1379_0043(*p);
    r2 = f_1379_0043(v);
    hi = (u16)r2 & 0xff00;
    if (r1 != r2) break;
  }
  *p = v;
  return 0;
}
