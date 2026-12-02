/* sks: ret=dxax near=0 */
/* r16x: seek handle slot i (word table s_0ef4:0x2420) to the 32-bit position pos with
   f_0000_0c57(handle, pos, 0) (RTL lseek), then record pos in the s_0ef4 dword table at 0x1320 + i*4.
   For slot 0 the seek only happens when the DGROUP sum (0x2a51:0x2a4f + 0x2a55:0x2a53) <= pos.
   The DOS call inside lseek sees the caller's registers, so the original's are reproduced:
   AX = ES = segment of s_0ef4, BX = i*2, SI = i, CX/DI unchanged, DX = low word of the sum (slot 0)
   or unchanged. Address taken: returns DX = high word of pos, AX = segment of s_0ef4. */
#include "ghidra.h"
extern char FAR s_0ef4[];
extern void FN f_0000_0c57(void);
u16 get_dx(void);
#pragma aux get_dx = 0x89 0xd0 value [ax] modify exact [ax];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
u16 get_di(void);
#pragma aux get_di = 0x89 0xf8 value [ax] modify exact [ax];
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_8(void);
#pragma aux pop_8 = 0x83 0xc4 0x08 modify exact [sp];
void regs(u16 sg, u16 b, u16 si, u16 c, u16 d, u16 x);
#pragma aux regs = 0x8e 0xc0 parm [ax] [bx] [si] [cx] [di] [dx] modify exact [es];
#define SEG0EF4 ((u16)((u32)(void FAR*)s_0ef4 >> 16))
u32 FN x_375a_067b(int i, u16 lo, u16 hi)
{
  u16 d0 = get_dx(), c0 = get_cx(), i0 = get_di();
  u16 FAR *t = (u16 FAR*)(s_0ef4 + 0x2420);
  int go = 1;
  if (i == 0) {
    u32 s = *(u32 FAR*)MK_DG(0x2a4f) + *(u32 FAR*)MK_DG(0x2a53);
    d0 = (u16)s;
    go = s <= (((u32)hi << 16) | lo);
  }
  if (go) {
    push_w(0); push_w(hi); push_w(lo); push_w(t[i]);
    regs(SEG0EF4, (u16)(i * 2), (u16)i, c0, i0, d0);
    f_0000_0c57();
    pop_8();
  }
  *(u16 FAR*)(s_0ef4 + 0x1322 + i * 4) = hi;
  *(u16 FAR*)(s_0ef4 + 0x1320 + i * 4) = lo;
  return ((u32)hi << 16) | SEG0EF4;
}
