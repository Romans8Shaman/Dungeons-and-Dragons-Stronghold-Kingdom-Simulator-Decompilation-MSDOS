/* sks: ret=dxax near=0 */
/* r16y: value of an item p: when the s_095d table entry for p's byte 0x0d (stride 0x95) is
   marked 0xff at +0x271c, its word at +0x271e; else, with m = p's byte 0x0f, the word m of a local
   copy of the 22-word DGROUP table at 0x6e48 (m <= 0x15), or m*0xfa + 0xf542 (16-bit, sign-extended
   into DX). The copy is made with the RTL copy f_0000_094f (CX = 0x2c, pops its own arguments). */
#include "ghidra.h"
extern char FAR s_095d[];
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
u32 FN x_59bd_29ea(u8 FAR *p)
{
  u16 t[0x17];
  u8 k, m;
  u16 o;
  push_w(get_ss()); push_w((u16)(void __near*)t);
  push_w(DGSEG); push_w(0x6e48);
  set_cx(0x2c);
  f_0000_094f();
  k = p[0x0d];
  o = (u16)(k * 0x95);
  if (*(u8 FAR*)(s_095d + (u16)(o + 0x271c)) == 0xff)
    return *(u16 FAR*)(s_095d + (u16)(o + 0x271e));
  m = p[0x0f];
  if (m <= 0x15) return t[m];
  return (u32)(long)(int)(u16)(m * 0xfa + 0xf542);
}
