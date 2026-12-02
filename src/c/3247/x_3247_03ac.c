/* sks: ret=dxax near=0 */
/* r16z: decode picture w into p (n bytes): without the flag byte, f_134c_008e(p, n) does it;
   else h = f_12cb_0020(w, 0L) (a loaded resource), f_12a6_010b(h->data 0x300, 0xff, 0),
   r = f_3247_0000(h->data, p, n), free h's 0x304 pointer and h (f_1337_0070), then
   f_3247_1cae(r, p, n). Returns r (or f_134c_008e's DX:AX). As in the original, n is in SI while the
   callees run, saved by hand below the 8 bytes of locals. */
#include "ghidra.h"
extern u32 FN f_134c_008e();
extern u8 FAR * FN f_12cb_0020();
extern void FN f_12a6_010b();
extern u32 FN f_3247_0000();
extern void FN f_1337_0070();
extern void FN f_3247_1cae();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* pop si, keeping DX:AX */
u32 rest_si_ret(u32 v);
#pragma aux rest_si_ret = 0x5e parm [dx ax] value [dx ax] modify exact [sp];
struct fr03 { u8 FAR *h; u32 r; };   /* h at bp-8, r at bp-4 */
u32 FN x_3247_03ac(u16 w, void FAR *p, u16 n, u8 flag)
{
  volatile struct fr03 f;
  save_si();
  set_si(n);
  if (flag == 0) return rest_si_ret(f_134c_008e(p, get_si()));
  f.h = f_12cb_0020(w, 0UL);
  f_12a6_010b(*(u32 FAR*)(f.h + 0x300), 0xff, 0);
  f.r = f_3247_0000(*(u32 FAR*)(f.h + 0x300), p, get_si());
  f_1337_0070(*(u32 FAR*)(f.h + 0x304));
  f_1337_0070(f.h);
  f_3247_1cae(f.r, p, get_si());
  return rest_si_ret(f.r);
}
