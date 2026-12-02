/* sks: ret=dxax near=0 */
/* r16w: close handle slot i of the s_0ef4 word table at 0x2420 (f_0000_2225 = RTL close)
   unless it is -1, then mark the slot -1. The address is taken, so DX:AX is reproduced:
   AX = segment of s_0ef4, DX = close's DX when it was called, else the caller's DX.
   The DOS call inside close sees the caller's registers, so it gets the original's
   AX = ES = segment of s_0ef4, BX = i*2, SI = i, CX/DX/DI unchanged (argument pushed by a pragma). */
#include "ghidra.h"
extern char FAR s_0ef4[];
extern u32 FN f_0000_2225(void);
u32 get_dxax(void);
#pragma aux get_dxax = value [dx ax] modify exact [];
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
void regs(u16 sg, u16 b, u16 si, u16 c, u16 d, u16 x);
#pragma aux regs = 0x8e 0xc0 parm [ax] [bx] [si] [cx] [di] [dx] modify exact [es];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
u16 get_di(void);
#pragma aux get_di = 0x89 0xf8 value [ax] modify exact [ax];
#define SEG0EF4 ((u16)((u32)(void FAR*)s_0ef4 >> 16))
u32 FN x_375a_004e(int i)
{
  u32 r = get_dxax();
  u16 c0 = get_cx(), d0 = get_di();
  u16 FAR *t = (u16 FAR*)(s_0ef4 + 0x2420);
  if (t[i] != 0xffff) {
    push_w(t[i]);
    regs(SEG0EF4, (u16)(i * 2), (u16)i, c0, d0, (u16)(r >> 16));
    r = f_0000_2225();
    pop_2();
  }
  t[i] = 0xffff;
  return (r & 0xffff0000UL) | SEG0EF4;
}
