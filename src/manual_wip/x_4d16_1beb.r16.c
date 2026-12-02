/* sks: ret=dxax near=0 args=--budget 2000000 */
/* r16: scans unit records (0x34 bytes in s_0726) from *idx up to g_8ffe for an enemy of p
   (owner byte via +0x1d differs from p's side at 0x2f) with level (+0x17 -> byte 0xf) <= lvl that
   passes f_4d16_052d(p, &s_122b[a], id). Returns it and advances *idx past it; NULL when done. */
#include "ghidra.h"
extern char FAR s_0726[];
extern char FAR s_122b[];
extern u8 FAR g_8ffe;
extern u8 FN f_4d16_052d();
void FAR * FN x_4d16_1beb(u8 FAR *p, u8 a, u8 lvl, int FAR *idx)
{
  u8 FAR *r;
  while ((int)g_8ffe > *idx) {
    r = (u8 FAR*)s_0726 + *idx * 0x34;
    if ((*(u8 FAR* FAR*)(r + 0x17))[0xf] <= lvl && **(u8 FAR* FAR*)(r + 0x1d) != p[0x2f]
        && f_4d16_052d(p, s_122b + a * 0x21, *idx))
      return s_0726 + (*idx)++ * 0x34;
    (*idx)++;
  }
  return 0;
}
