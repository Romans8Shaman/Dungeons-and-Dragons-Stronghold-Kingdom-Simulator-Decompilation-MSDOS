/* sks: ret=al near=0 */
/* r16z: total of a building's p[0x30] parts: with t = the 7-byte DGROUP table DS:4a0b
   (copied to the frame by the RTL copy f_0000_094f, CX = 7), each part adds
   max(1, f_1337_005c(t[p[0x2f]]) + (signed char)f_3ce8_118b(p[0x2d]) + 1). The low byte of the
   total goes to p[0x31] and p[0x32] (and AL), and bit 4 of p[0x28] is set.
   Frame laid out as the original's (t at bp-0xa, total at bp-2, depth 0xe incl. its SI/DI; i and r take the SI/DI slots). */
#include "ghidra.h"
extern void FN f_0000_094f(void);
extern u8 FN f_1337_005c();
extern u8 FN f_3ce8_118b();
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
/* p's bytes read/written through [bp+6] with BX only, so no SI/DI is saved (frame as the original) */
u8 p30(void);
#pragma aux p30 = 0xc4 0x5e 0x06 0x26 0x8a 0x47 0x30 value [al] modify exact [ax bx es];
u8 p2f(void);
#pragma aux p2f = 0xc4 0x5e 0x06 0x26 0x8a 0x47 0x2f value [al] modify exact [ax bx es];
u8 p2d(void);
#pragma aux p2d = 0xc4 0x5e 0x06 0x26 0x8a 0x47 0x2d value [al] modify exact [ax bx es];
/* les bx,[bp+6]; mov es:[bx+31],al; mov es:[bx+32],al; or byte es:[bx+28],10h */
void pfin(u8 v);
#pragma aux pfin = 0xc4 0x5e 0x06 0x26 0x88 0x47 0x31 0x26 0x88 0x47 0x32 0x26 0x80 0x4f 0x28 0x10 parm [al] modify exact [bx es];
/* t[k] with BX only: mov bx,ax; add bx,bp; mov al,ss:[bx-0xa]  (t is at bp-0xa) */
u8 tk(u16 k);
#pragma aux tk = 0x8b 0xd8 0x03 0xdd 0x36 0x8a 0x47 0xf6 parm [ax] value [al] modify exact [ax bx];
struct fr11 { u16 i; u16 r; u8 t[7]; u8 pad; u16 sum; };   /* i,r stand in for the saved DI/SI */
u8 FN x_3ce8_11cb(u8 FAR *p)
{
  struct fr11 f;
  push_w(get_ss()); push_w((u16)(void __near*)f.t);
  push_w(DGSEG); push_w(0x4a0b);
  set_cx(7);
  f_0000_094f();
  f.sum = 0;
  for (f.i = 0; (int)f.i < (int)p30(); f.i++) {
    f.r = f_1337_005c((u16)tk(p2f()));
    f.r = (u8)f.r + (int)(signed char)f_3ce8_118b((u16)p2d()) + 1;
    if ((int)f.r <= 0) f.r = 1;
    f.sum += f.r;
  }
  pfin((u8)f.sum);
  return (u8)f.sum;
}
