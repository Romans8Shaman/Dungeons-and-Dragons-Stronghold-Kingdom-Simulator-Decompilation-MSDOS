/* sks: ret=void near=0 */
/* r16z: show picture p for page sel. A local copy of the 5-word table at DGROUP 0x715b is
   made with f_0000_094f (CX = 0xa, pops its own arguments). sel == 0: draw image g_89cd with that
   local mask table (f_12d3_002f(g_89cd, 0, 0, table, 0)). Then DGROUP 0x42e = sel*0xd + 0x9e,
   0x42c = 0xb; load v = f_1337_0020(g_937c); 0x430 = 0xa000; f_12c4_0057(p, v, 0x13f, 0xe0); and
   store the current timer dword (*g_015b) at 0x898a. */
#include "ghidra.h"
extern void FAR * __near g_89cd;
extern void FAR * __near g_937c;
extern volatile u16 __near g_042e, g_042c, g_0430;
extern volatile u16 __near g_898a, g_898c;
extern volatile u16 FAR * __near g_015b;
extern int FN f_12d3_002f();
extern u32 FN f_1337_0020();
extern int FN f_12c4_0057();
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void FN x_5c75_078f(void FAR * volatile p, volatile u8 sel)
{
  volatile struct { u16 t[5]; u16 lo, hi; } L;
  push_w(get_ss()); push_w((u16)(void __near*)L.t);
  push_w(DGSEG); push_w(0x715b);
  set_cx(0xa);
  f_0000_094f();
  if (sel == 0) f_12d3_002f(g_89cd, 0, 0, (u16 FAR*)L.t, 0);
  g_042e = sel * 0xd + 0x9e;
  g_042c = 0xb;
  { u32 v = f_1337_0020(g_937c); L.hi = (u16)(v >> 16); L.lo = (u16)v; }
  g_0430 = 0xa000;
  f_12c4_0057(p, ((u32)L.hi << 16) | L.lo, 0x13f, 0xe0);
  { volatile u16 FAR *t = g_015b; u16 hi = t[1], lo = t[0]; g_898c = hi; g_898a = lo; }
}
/* PARKED r16z (21:04 ET): failed the first deep run (round rule: park on the first deep failure). See PROGRESS part 41. */
