/* sks: ret=void near=0 */
/* r16: writes a line to file h: the string s (if not NULL), then the 2-byte line end at
   DGROUP:273a. */
#include "ghidra.h"
/* Borland keeps h in SI and the DOS calls in the callees see SI: load it there too. */
void si_from_arg(void);
#pragma aux si_from_arg = 0x8b 0x76 0x06 modify exact [si];
extern int FN f_0000_2d9b();
extern int FN f_0000_2fa8();
void FN x_354f_10c5(int h, char FAR *s)
{
  si_from_arg();
  if (s) f_0000_2fa8(h, s, f_0000_2d9b(s));
  f_0000_2fa8(h, MK_DG(0x273a), 2);
}
