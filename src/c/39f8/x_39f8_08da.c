/* sks: ret=al near=0 */
/* r16z: write all: 1 when n (third arg) is 0, else 1 when f_0000_2fa8(h, buf, n) returns n,
   else 0. As in the original, n is in SI (saved below the 2-byte local, seen by the callee), the
   result is kept in the local, and only AL is set. */
#include "ghidra.h"
extern u16 FN f_0000_2fa8();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* push si */
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
/* mov si,[bp+0c] */
void ld_si_n(void);
#pragma aux ld_si_n = 0x8b 0x76 0x0c modify exact [];
/* cmp [bp-2],si; mov al,0; jne +2; mov al,1 */
void al_eq(void);
#pragma aux al_eq = 0x39 0x76 0xfe 0xb0 0x00 0x75 0x02 0xb0 0x01 modify exact [al];
void set_al(u8 v);
#pragma aux set_al = parm [al] modify exact [];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
u8 FN x_39f8_08da(u16 h, void FAR *buf, u16 n)
{
  volatile u16 r;
  save_si();
  ld_si_n();
  if (n == 0) { set_al(1); goto out; }
  push_si();
  r = f_0000_2fa8(h, buf);       /* + n pushed first (push si) */
  drop2();
  al_eq();
out:
  rest_si();
  return rd_al();
}
