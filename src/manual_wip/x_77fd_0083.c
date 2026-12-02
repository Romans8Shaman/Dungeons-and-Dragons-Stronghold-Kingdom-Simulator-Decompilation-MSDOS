/* sks: ret=void near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_9390[];
extern u8 FAR * FN f_1337_0020();
extern int FN f_77fd_0000();

void FN x_77fd_0083(u8 k)
{
  u8 FAR *p = f_1337_0020(g_9390[k]);
  u16 n = *(u16 FAR*)(g_9390[k] + 5);
  if (n == 0) return;
  p[n - 1] = 0;
  f_77fd_0000(p);
}
