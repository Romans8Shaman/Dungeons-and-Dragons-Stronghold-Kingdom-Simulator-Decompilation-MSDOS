/* sks: ret=al near=0 */
/* r16: returns 0xe2 when (flags & mask) is non-zero, else f_12a6_003e(a, b, c). */
#include "ghidra.h"
extern u8 FN f_12a6_003e();
u8 FN x_2786_049f(u8 a, u8 b, u8 c, u8 flags, u8 mask)
{
  if (flags & mask) return 0xe2;
  return f_12a6_003e(a, b, c);
}
