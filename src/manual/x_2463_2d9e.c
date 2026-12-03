/* sks: ret=void near=0 */
/* r16z: build a 256-entry shade table. t = local copy of the 11 bytes at DGROUP 0x50e
   (f_0000_094f, CX = 11). If the table pointer g_050a is null, g_050a = f_1337_0043(0x100).
   r = f_1337_0020(g_90d0) (an RGB triple table). g_050a[0] = 0; for i = 1..255: d = max of
   r[3i], r[3i+1], r[3i+2]; g_050a[i] = t[(u16)(d * 11) >> 6]. i in SI, d in DI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * volatile __near g_050a;
extern volatile u32 FAR g_90d0;
extern void FAR * FN f_1337_0043();
extern u8 FAR * FN f_1337_0020();
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
u8 ss_rdb(u16 a);
#pragma aux ss_rdb = 0x8b 0xd8 0x36 0x8a 0x07 parm [ax] value [al] modify exact [bx al];
void FN x_2463_2d9e(void)
{
  volatile struct { u8 t[11]; u8 pad; u8 FAR *q; u8 FAR *r; } L;
  rm_save_sidi();
  push_w(get_ss()); push_w((u16)(void __near*)L.t);
  push_w(DGSEG); push_w(0x50e);
  set_cx(11);
  f_0000_094f();
  if (g_050a == 0) g_050a = (u8 FAR*)f_1337_0043(0x100UL);
  L.q = f_1337_0020(g_90d0);
  L.r = L.q;
  g_050a[0] = 0;
  for (rm_set_si(1); (int)rm_get_si() < 0x100; rm_set_si(rm_get_si() + 1)) {
    rm_set_di(L.r[rm_get_si() * 3]);
    if (L.r[rm_get_si() * 3 + 1] > rm_get_di()) rm_set_di(L.r[rm_get_si() * 3 + 1]);
    if (L.r[rm_get_si() * 3 + 2] > rm_get_di()) rm_set_di(L.r[rm_get_si() * 3 + 2]);
    g_050a[rm_get_si()] = ss_rdb(((u16)(rm_get_di() * 11) >> 6) + (u16)(void __near*)L.t);
  }
  rm_rest_sidi();
}
