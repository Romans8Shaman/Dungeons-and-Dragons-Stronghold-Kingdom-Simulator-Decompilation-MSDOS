/* sks: ret=al near=0 */
/* r16v: text entry k (byte) of the DGROUP far-pointer table at 0x9390: p = f_1337_0020(entry)
   (DX:AX); n = entry word +5; if n != 0, cut the text at n-1 and lay it out with x_77fd_0000(p).
   AL: x_77fd_0000's AL when it is called, else the low byte of p's segment word.
   The callees' mouse/BIOS calls see the caller's registers, so each call gets the original's:
   1st call SI = caller's SI, AX = BX = k*4, DX = ES = DGROUP; 2nd call AX = ES = p's segment,
   DX = BX = p's offset, SI = n. Arguments are pushed by one-instruction pragmas. */
#include "ghidra.h"
extern u32 FN f_1337_0020(void);
extern u8 FN f_77fd_0000(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
void regs1(u16 k4, u16 dg, u16 si);
#pragma aux regs1 = 0x89 0xc3 0x8e 0xc2 parm [ax] [dx] [si] modify exact [bx es];
void regs2(u16 sg, u16 of, u16 si);
#pragma aux regs2 = 0x89 0xd3 0x8e 0xc0 parm [ax] [dx] [si] modify exact [bx es];
u16 get_si(void);
#pragma aux get_si = 0x89 0xf0 value [ax] modify exact [ax];
u8 FN x_77fd_0083(int kk)
{
  u16 si0 = get_si();
  u16 k4 = (u16)((u8)kk) << 2;
  u32 r;
  u16 n, sg, of;
  push_w(*(u16 FAR*)MK_DG(0x9392 + k4));
  push_w(*(u16 FAR*)MK_DG(0x9390 + k4));
  regs1(k4, DGSEG, si0);
  r = f_1337_0020();
  pop_4();
  n = *(u16 FAR*)(*(u8 FAR* FAR*)MK_DG(0x9390 + k4) + 5);
  sg = (u16)(r >> 16); of = (u16)r;
  if (n == 0) return (u8)sg;
  ((u8 FAR*)MK_FP(sg, of))[(u16)(n - 1)] = 0;
  push_w(sg);
  push_w(of);
  regs2(sg, of, n);
  {
    u8 v = f_77fd_0000();
    pop_4();
    return v;
  }
}
