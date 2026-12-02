/* sks: ret=ax near=0 */
/* r16: pixel width of a string: sum of the font's width table (font + 0xa1 + ch). 0 for NULL. */
#include "ghidra.h"
int FN x_20bf_06ea(u8 FAR *s, u8 FAR *font)
{
  int w = 0;
  uint i = 0;
  if (s == 0) return 0;
  while (s[i]) { w += font[s[i] + 0xa1]; i++; }
  return w;
}
