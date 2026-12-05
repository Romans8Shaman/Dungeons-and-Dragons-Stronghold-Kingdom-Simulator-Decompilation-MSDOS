/* sks: ret=void near=0 */
/* r16z: blink three palette entries. A = local copy of the 18 bytes at DGROUP 0x846 (three
   pairs of RGB triples), B = local copy of the 10 bytes at 0x858 (f_0000_094f). Only when
   f_1315_0034(g_9001) >= 9 (timer elapsed): g_9001 = *g_015b, g_9005 = !g_9005;
   f_12a6_011a(&A[g_9005 * 3], 0xef, 1), (&A[6 + g_9005 * 3], 0xee, 1), (&A[12 + ...], 0xeb, 1).
   Then if !g_0845, !g_0439, g_9016 == 1 and f_1315_0034(g_9006) >= 4: f_12de_0020(&B);
   f_2d89_0000(); f_12de_0025(&B). Locals in the original's frame layout. */
#include "ghidra.h"
extern volatile u32 __near g_9001;
extern volatile u8 __near g_9005;
extern volatile u32 __near g_9006;
extern volatile u8 __near g_0845;
extern volatile u8 FAR g_0439;
extern volatile u8 FAR g_9016;
extern u16 FAR * FAR g_015b;
extern u32 FN f_1315_0034();
extern int FN f_12a6_011a();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_2d89_0000();
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void FN x_2d89_005b(void)
{
  volatile struct { u8 A[18]; u8 B[10]; } L;
  push_w(get_ss()); push_w((u16)(void __near*)L.A);
  push_w(DGSEG); push_w(0x846);
  set_cx(0x12);
  f_0000_094f();
  push_w(get_ss()); push_w((u16)(void __near*)L.B);
  push_w(DGSEG); push_w(0x858);
  set_cx(0xa);
  f_0000_094f();
  if (f_1315_0034(g_9001) < 9) return;
  { u16 hi = g_015b[1], lo = g_015b[0]; ((volatile u16 __near*)&g_9001)[1] = hi; ((volatile u16 __near*)&g_9001)[0] = lo; }
  g_9005 = (g_9005 == 0) ? 1 : 0;
  f_12a6_011a((u8 FAR*)&L.A[g_9005 * 3], 0xef, 1);
  f_12a6_011a((u8 FAR*)&L.A[6 + g_9005 * 3], 0xee, 1);
  f_12a6_011a((u8 FAR*)&L.A[12 + g_9005 * 3], 0xeb, 1);
  if (g_0845 == 0 && g_0439 == 0 && g_9016 == 1 && f_1315_0034(g_9006) >= 4) {
    f_12de_0020((u8 FAR*)L.B);
    f_2d89_0000();
    f_12de_0025((u8 FAR*)L.B);
  }
}
