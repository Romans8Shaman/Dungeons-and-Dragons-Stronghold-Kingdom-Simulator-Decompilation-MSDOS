/* sks: ret=void near=0 */
#include "ghidra.h"
extern volatile u32 FAR * FAR g_015b;   /* points at the BIOS tick counter */
/* wait for n timer ticks */
void FN x_4f37_0000(int n)
{
  u32 t;
  while (n-- != 0) {
    t = *g_015b;
    while (*g_015b == t) ;
  }
}
