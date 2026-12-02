/* sks: ret=al near=0 */
/* r16: transfers n bytes with f_0000_0d07(a, b, c, n); 1 if n is 0 or all n were done, else 0.
   Borland keeps n in SI, and the DOS call inside f_0000_0d07 sees SI, so the C puts n there too. */
#include "ghidra.h"
extern int FN f_0000_0d07();
void si_from_n(void);   /* mov si,[bp+0xc]: loads n without touching AX (AL also leaks into the DOS call) */
#pragma aux si_from_n = 0x8b 0x76 0x0c modify exact [si];
u8 FN x_39f8_0000(int a, int b, int c, int n)
{
  if (n == 0) return 1;
  si_from_n();
  return f_0000_0d07(a, b, c, n) == n;
}
