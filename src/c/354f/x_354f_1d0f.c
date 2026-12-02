/* sks: ret=ax near=0 */
/* r16: number from the digits in a string (non-digits skipped; ctype table at DGROUP:8519,
   bit 2 = digit). */
#include "ghidra.h"
extern u8 FAR g_8519[];
int FN x_354f_1d0f(char FAR *s)
{
  int v = 0;
  for (; *s; s++)
    if (g_8519[(int)*s] & 2) v = *s + v * 10 - 0x30;
  return v;
}
