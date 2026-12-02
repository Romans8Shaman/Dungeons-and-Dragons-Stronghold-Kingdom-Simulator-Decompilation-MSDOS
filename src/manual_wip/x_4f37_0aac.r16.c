/* sks: ret=void near=0 */
/* r16: draws entry i (< 250) of a far-pointer table at (0xeb, 0x3c + 14*i) via f_4f37_0813. */
#include "ghidra.h"
extern void FN f_4f37_0813();
void FN x_4f37_0aac(void FAR * FAR *tbl, int i)
{
  if (i < 0xfa) f_4f37_0813(0xeb, i * 0xe + 0x3c, tbl[i]);
}
