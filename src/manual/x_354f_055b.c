/* sks: ret=void near=0 */
/* r16z: draw a number field in menu row r and let the drawer clamp it. L = local copy of the
   5 words at DGROUP 0x26ad (f_0000_094f, CX = 10); L[0] = *v, L[1] = y = r * 15 + 0x1d, L[3] = y + 0xb.
   f_12d3_002f(s, 0x16, y, &L, 0); g_042c = 0x2a, g_042e = y; f_12c4_002f(t, g_8a25, 0xde, 0xf).
   If g_042c < *v: L[0] = g_042c and f_12d3_002f(s, 0x16, y, &L, 0) again. *v = g_042c;
   f_12c4_002a(0x5f, g_8a25, 0xf). r lives in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern void FAR * FAR g_8a25;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern int FN f_12d3_002f();
extern int FN f_12c4_002f();
extern int FN f_12c4_002a();
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
/* DX the original leaves at the f_12d3_002f calls: mov dx,0xf; imul dx leaves the high word
   of r*15 in DX (Watcom's imul-with-immediate form never touches DX, which was the leak:
   deep DX 65529 vs 0 inside f_12d3_002f's ints). */
u16 dx_imul15(u16 v);
#pragma aux dx_imul15 = 0xba 0x0f 0x00 0xf7 0xea parm [ax] value [dx] modify exact [ax dx];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void FN x_354f_055b(void FAR * volatile s, void FAR * volatile t, u16 FAR * volatile v, volatile int r)
{
  volatile u16 L[5];
  rm_save_si();
  rm_set_si(r);
  push_w(get_ss()); push_w((u16)(void __near*)L);
  push_w(DGSEG); push_w(0x26ad);
  set_cx(10);
  f_0000_094f();
  L[0] = *v;
  L[1] = r * 15 + 0x1d;
  L[3] = L[1] + 0xb;
  f_12d3_002f((dx_imul15((u16)r), s), 0x16, r * 15 + 0x1d, (void FAR*)L, 0);
  g_042c = 0x2a;
  g_042e = r * 15 + 0x1d;
  /* original sets DX = DGROUP (mov dx,0x1410) for the g_042e store, still live at this call;
     rm_set_dx sits in the first argument, which Watcom evaluates last */
  f_12c4_002f((rm_set_dx(DGSEG), t), g_8a25, 0xde, 0xf);
  if (g_042c < *v) {
    L[0] = g_042c;
    f_12d3_002f((dx_imul15((u16)r), s), 0x16, r * 15 + 0x1d, (void FAR*)L, 0);
  }
  *v = g_042c;
  f_12c4_002a(0x5f, g_8a25, 0xf);
  rm_rest_si();
}
