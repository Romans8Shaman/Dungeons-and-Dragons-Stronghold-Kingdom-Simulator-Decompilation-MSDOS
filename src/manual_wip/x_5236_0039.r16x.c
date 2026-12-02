/* sks: ret=al near=0 */
/* r16x: copy a 32-bit byte count from src to dst in chunks of at most 0xff00, normalizing both
   far pointers (f_12a6_0025) before each chunk and calling f_0000_26d7 (memcpy) on it; the pointers
   then advance by offset only. AL is the last memcpy's AL, or the entry AL when the count is 0. */
#include "ghidra.h"
extern char FAR * FN f_12a6_0025();
extern u8 FN f_0000_26d7();
u8 get_al(void);
#pragma aux get_al = value [al] modify exact [];
u8 FN x_5236_0039(char FAR *d, char FAR *s, u32 n)
{
  u8 r = get_al();
  while (n != 0) {
    u16 c;
    d = f_12a6_0025(d);
    s = f_12a6_0025(s);
    c = n > 0xff00UL ? 0xff00 : (u16)n;
    r = f_0000_26d7(d, s, c);
    d += c;
    s += c;
    n -= c;
  }
  return r;
}
