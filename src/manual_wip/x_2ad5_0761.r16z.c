/* sks: ret=dxax near=0 */
/* r16z: paragraph-align a buffer: when p's offset is a multiple of 16 return
   f_12cb_0025(p) (normalised p); else move n - 15 bytes from p down to (p's segment + 1):(offset
   & 0xfff0) (f_0000_26d7) and return that pointer normalised. As in the original: the offset is
   in SI (saved below the 6-byte locals: aligned offset at bp-6, segment + 1 at bp-4, segment at
   bp-2). */
#include "ghidra.h"
extern u32 FN f_12cb_0025();
extern void FN f_0000_26d7();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x06 modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
u32 rest_si_ret(u32 v);
#pragma aux rest_si_ret = 0x5e parm [dx ax] value [dx ax] modify exact [sp];
/* f.s = seg(p); f.s1 = f.s + 1 (via AX); f.o = SI & 0xfff0 (via DX); then push n - 15, p, the
   new pointer: the callee starts with AX = n - 15 and DX = f.o, as in the original:
   (f.s = seg(p) in C, then) mov ax,[bp-2]; inc ax; mov dx,si; and dx,0fff0h; mov [bp-4],ax;
   mov [bp-6],dx; mov ax,[bp+0a]; add ax,0fff1h; push ax; push [bp+8]; push [bp+6];
   push [bp-4]; push [bp-6] */
void setup_move(void);
#pragma aux setup_move = 0x8b 0x46 0xfe 0x40 0x8b 0xd6 0x83 0xe2 \
    0xf0 0x89 0x46 0xfc 0x89 0x56 0xfa 0x8b 0x46 0x0a 0x05 0xf1 0xff 0x50 0xff 0x76 0x08 0xff \
    0x76 0x06 0xff 0x76 0xfc 0xff 0x76 0xfa modify exact [ax dx sp];
/* push [bp-4]; push [bp-6] */
void push_new(void);
#pragma aux push_new = 0xff 0x76 0xfc 0xff 0x76 0xfa modify exact [sp];
void drop10(void);
#pragma aux drop10 = 0x83 0xc4 0x0a modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
struct fr { u16 o; u16 s1; u16 s; };   /* bp-6, bp-4, bp-2 */
#pragma disable_message(202)
u32 FN x_2ad5_0761(void FAR *p, u16 n)
{
  volatile struct fr f;
  u32 r;
  save_si();
  ld_si();
  if (!(get_si() & 0xf)) return rest_si_ret(f_12cb_0025(p));
  f.s = (u16)((u32)p >> 16);
  setup_move(); f_0000_26d7(); drop10();
  push_new();
  r = f_12cb_0025();
  drop4();
  return rest_si_ret(r);
}
