/* sks: ret=dxax near=0 */
/* r16z: resize block old to n bytes, retrying (as x_375a_075a): old == 0 -> x_375a_075a(n).
   Otherwise f_12f8_0039(0), then loop: fatal 0x13 if n == 0; f_13a6_002f(old, n) if g_61b0 else
   f_0000_19a6(old, n); on failure f_375a_12dc(n) (0 -> return 0). */
#include "ghidra.h"
extern volatile u8 FAR g_61b0;
extern void FAR * FN f_0000_19a6();
extern void FAR * FN f_13a6_002f();
extern void FAR * FN f_375a_075a();
extern int FN f_12f8_0039();
extern int FN f_12ce_0020();
extern u8 FN f_375a_12dc();
void FAR * FN x_375a_0822(void FAR * volatile old, volatile u32 n)
{
  void FAR * volatile p;
  if (old == 0) return f_375a_075a(n);
  f_12f8_0039(0);
  do {
    if (n == 0) f_12ce_0020(0x13);
    if (g_61b0) p = f_13a6_002f(old, n);
    else p = f_0000_19a6(old, n);
    if (p == 0 && f_375a_12dc(n) == 0) return 0;
  } while (p == 0);
  return p;
}
