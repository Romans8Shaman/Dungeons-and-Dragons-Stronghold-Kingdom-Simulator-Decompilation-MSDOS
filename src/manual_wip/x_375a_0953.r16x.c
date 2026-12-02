/* sks: ret=dxax near=0 */
/* r16x: printf into a 200-byte stack buffer (f_0000_2ca1 = vsprintf(buf, fmt, args)), then
   advance the 8-slot ring index DGROUP 0x2a7b, pass the slot's dword (0x2a5b + slot*4) and the length+1
   to f_375a_0822, give that result and the buffer to f_0000_2d31, and store its DX:AX back in the slot
   and return it. The original leaves the buffer pointer on the stack as f_0000_2d31's last 2 arguments.
   This is reproduced with push pragmas (f_0000_2d31's frame sits at the same depth).
   g2c lost the printf arguments. Matched for the callees, which see it: the buffer sits at bp-0xce as
   in the original (DOS write gets its offset), and DGROUP is read through DS so ES keeps vsprintf's
   value. */
#include "ghidra.h"
extern int FN f_0000_2ca1();
extern u32 FN f_375a_0822();
extern u32 FN f_0000_2d31();
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
#define NB(o) (*(u8 __near*)(o))
#define NW(o) (*(u32 __near*)(o))
u32 FN x_375a_0953(char FAR *fmt, ...)
{
  char buf[0xce];
  int n;
  u32 r;
  NB(0x2a7b) = (u8)((NB(0x2a7b) + 1) & 7);
  n = f_0000_2ca1((char FAR*)buf, fmt, (void FAR*)(&fmt + 1));
  push_w(get_ss()); push_w((u16)buf);   /* the buffer pointer stays pushed below both calls */
  r = f_375a_0822(NW(0x2a5b + (u16)NB(0x2a7b) * 4), (long)(n + 1));
  r = f_0000_2d31(r);                     /* its 3rd/4th argument words are the buffer pointer */
  pop_4();
  NW(0x2a5b + (u16)NB(0x2a7b) * 4) = r;
  return NW(0x2a5b + (u16)NB(0x2a7b) * 4);
}
