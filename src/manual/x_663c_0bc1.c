/* sks: ret=ax near=0 */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FN f_1356_0034();
/* Callers use AL only. */
u8 FN x_663c_0bc1(void)
{
  u8 k = f_1356_0034();
  u8 FAR *p;
  if (k == 0xff) return 0;
  p = ((u8 FAR* FAR*)s_117a)[k];
  if (p[0x86] < 4) return 4;
  if (p[0x86] >= 9) return 0;
  return p[0x86] + 1;
}
