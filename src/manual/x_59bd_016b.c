/* sks: ret=al near=0 */
/* r16w: add n * f_59bd_29ea(a, b) (through f_1322_0052(p, amount), DX:AX) to the 32-bit
   counter at p+0x10, then f_59bd_002e(p); only if n != 0 and the s_095d table entry for p's byte 0x0d
   (stride 0x95, +0x271c) is not 0xff. The g2c C read that table through p's segment.
   AL: 0 when n == 0, low byte of k*0x95 when the entry is 0xff, else f_59bd_002e's AL. */
#include "ghidra.h"
extern char FAR s_095d[];
extern u32 FN f_59bd_29ea();
extern u32 FN f_1322_0052();
extern u8 FN f_59bd_002e();
u8 FN x_59bd_016b(int a, int b, int nn, u8 FAR *p)
{
  u8 n = (u8)nn;
  u16 m;
  u32 v;
  if (n == 0) return 0;
  m = (u16)(p[0x0d] * 0x95);
  if (*(u8 FAR*)(s_095d + (u16)(m + 0x271c)) == 0xff) return (u8)m;
  v = f_59bd_29ea(a, b);
  v = f_1322_0052(p, (u32)n * v);
  *(u32 FAR*)(p + 0x10) += v;
  return f_59bd_002e(p);
}
