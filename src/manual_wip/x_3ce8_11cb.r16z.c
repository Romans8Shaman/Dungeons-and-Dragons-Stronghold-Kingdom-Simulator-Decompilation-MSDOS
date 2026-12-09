/* sks: ret=al near=0 */
/* x_3ce8_11cb true-C rewrite: total of a building's
   p[0x30] parts: with t = the 7-byte DGROUP table
   DS:4a0b (copied to the frame by the RTL copy
   f_0000_094f, CX = 7), each part adds max(1,
   f_1337_005c(t[p[0x2f]]) + (signed char)f_3ce8_118b(
   p[0x2d]) + 1). The low byte of the total goes to
   p[0x31] and p[0x32] (and AL), and bit 4 of p[0x28] is
   set. Frame as the original's: the struct spans the
   whole 0xe below BP (t at bp-0xa, sum at bp-2), i and
   r are struct fields so Watcom saves no registers.
   The copy call keeps the manual pushes (the
   callee cleans its own 8 bytes and takes the count in
   CX, so a cdecl C call would double-clean); everything
   else - the part reads, the table lookup, the signed
   clamp, the final stores - is plain C (his p30 / p2f /
   p2d / tk / pfin byte helpers are gone). */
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
/* SI/DI are managed by hand (stack save/restore in the
   body), so Watcom must not save them above the frame */
void save_sidi(void);   /* push si; push di */
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);   /* pop di; pop si */
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
#pragma aux x_3ce8_11cb "_*" modify [ax bx cx dx si di es];
struct fr11 { u16 i; u16 r; u8 t[7]; u8 pad; u16 sum; };
/* p is only ever read through a volatile reload of its
   frame slot, so Watcom addresses it via ES:BX per use
   (as the original does) and never caches it in SI:DI -
   caching it in SI was what made Watcom save SI/DI above
   the frame and shift the table off bp-0xa, which the
   out-of-table reads (p[0x2f] can exceed 6) expose. */
#define PP (*(u8 FAR * volatile *)&p)
u8 FN x_3ce8_11cb(u8 FAR *p)
{
  struct fr11 f;
  save_sidi();
  push_w(get_ss()); push_w((u16)(void __near*)f.t);
  push_w(DGSEG); push_w(0x4a0b);
  set_cx(7);
  f_0000_094f();
  f.sum = 0;
  for (f.i = 0; (int)f.i < (int)PP[0x30]; f.i++) {
    int r;
    f.r = f_1337_005c((u16)f.t[PP[0x2f]]);
    r = (int)f.r + (int)(s8)f_3ce8_118b((u16)PP[0x2d]) + 1;
    if (r <= 0) r = 1;
    f.r = (u16)r;
    f.sum += f.r;
  }
  PP[0x31] = (u8)f.sum;
  PP[0x32] = (u8)f.sum;
  PP[0x28] |= 0x10;
  rest_sidi();
  return (u8)f.sum;
}
