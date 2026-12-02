/* sks: ret=void near=0 args= */
/* r16z: unit experience / level-up. cls = byte s_095d:(type*0x95 + 0x271c) (0xff -> 0);
   t = threshold long s_11b1:(cls*0x94 + level*4) (level = byte +0x0f). If t == 0, exp (long
   +0x10) = previous threshold + 1. Else if t <= exp (unsigned): exp = t + 1, level += 1, and
   g = f_1322_004d(u) is added to bytes +0x31 and +0x32. The auto C read both tables through u's
   segment. */
#include "ghidra.h"
extern char FAR s_095d[];
extern char FAR s_11b1[];
extern char FN f_1322_004d();
void FN x_59bd_002e(u8 FAR *u)
{
  volatile struct { char g; u8 cls; char FAR *p; } l;
  u32 FAR *t;
  char g;
  l.p = s_095d + (u16)u[0xd] * 0x95 + 0x26d6;
  l.cls = l.p[0x46];
  if (l.cls == 0xff) l.cls = 0;
  t = (u32 FAR*)(s_11b1 + (u16)l.cls * 0x94 + (u16)u[0xf] * 4);
  if (*t == 0) {
    *(u32 FAR*)(u + 0x10) = *(u32 FAR*)(s_11b1 + (u16)l.cls * 0x94 + (u16)u[0xf] * 4 - 4) + 1;
    return;
  }
  if (*(u32 FAR*)(s_11b1 + (u16)l.cls * 0x94 + (u16)u[0xf] * 4) > *(u32 FAR*)(u + 0x10)) return;
  *(u32 FAR*)(u + 0x10) = *(u32 FAR*)(s_11b1 + (u16)l.cls * 0x94 + (u16)u[0xf] * 4) + 1;
  u[0xf]++;
  g = f_1322_004d(u);
  u[0x31] += g;
  u[0x32] += g;
}
