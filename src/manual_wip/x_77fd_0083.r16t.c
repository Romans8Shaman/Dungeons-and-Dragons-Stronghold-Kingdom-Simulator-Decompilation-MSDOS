/* sks: ret=al near=0 */
/* r16t: text entry k (byte) of the DGROUP far-pointer table at 0x9390: p = f_1337_0020(entry)
   (DX:AX); n = entry word +5; if n != 0, cut the text at n-1 and lay it out with x_77fd_0000(p).
   AL: x_77fd_0000's AL when it is called, else the low byte of p's segment word. */
#include "ghidra.h"
extern u32 FN f_1337_0020();
extern u8 FN f_77fd_0000();
u8 FN x_77fd_0083(int kk)
{
  u8 k = (u8)kk;
  u8 FAR *e = ((u8 FAR* FAR*)MK_DG(0x9390))[k];
  u32 r = f_1337_0020(e);
  u8 FAR *p = (u8 FAR*)r;
  u16 n = *(u16 FAR*)(((u8 FAR* FAR*)MK_DG(0x9390))[k] + 5);
  if (n == 0) return (u8)(r >> 16);
  p[(u16)(n - 1)] = 0;
  return f_77fd_0000(p);
}
