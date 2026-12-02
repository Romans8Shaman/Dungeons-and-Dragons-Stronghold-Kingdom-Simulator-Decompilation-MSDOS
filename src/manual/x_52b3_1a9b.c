/* sks: ret=void near=0 */
/* r16u: f_1322_0075(word at s_0726:k*0x34+0x1b). The callee's BIOS calls see the caller's
   registers, so the C hands it the original's AX = BX = k*0x34, DX = ES = segment of s_0726, and
   CX/SI/DI unchanged (the argument word is pushed by a one-instruction pragma). */
#include "ghidra.h"
extern char FAR s_0726[];
extern void FN f_1322_0075(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_w(void);
#pragma aux pop_w = 0x83 0xc4 0x02 modify exact [sp];
void setregs(u16 m, u16 sg, u16 c);
#pragma aux setregs = 0x89 0xc3 0x8e 0xc2 parm [ax] [dx] [cx] modify exact [bx es];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
void FN x_52b3_1a9b(int kk)
{
  u16 c0 = get_cx();
  u16 m = (u16)((u8)kk * 0x34);
  push_w(*(u16 FAR*)(s_0726 + (u16)(m + 0x1b)));
  setregs(m, (u16)((u32)(void FAR*)s_0726 >> 16), c0);
  f_1322_0075();
  pop_w();
}
