/* sks: ret=dxax near=0 */
/* r16w: paragraph-align a far buffer before handing it to f_12cb_0025: if the offset is not a
   multiple of 16, the n-15 bytes are moved (f_0000_26d7 = RTL memmove) to (seg+1):(off & 0xfff0)
   and that pointer is used. The callee's DX:AX passes through. */
#include "ghidra.h"
extern u32 FN f_12cb_0025();
extern void FN f_0000_26d7();
u32 FN x_2ad5_0761(u16 off, u16 sg, int n)
{
  void FAR *q;
  if ((off & 0xf) == 0) return f_12cb_0025(off, sg);
  q = MK_FP(sg + 1, off & 0xfff0);
  f_0000_26d7(q, MK_FP(sg, off), n - 15);
  return f_12cb_0025(q);
}
