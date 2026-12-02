/* sks: ret=al near=0 */
/* r16: dice roll: sum of n rolls of (f_1337_005c(sides) + 1), as a byte. */
#include "ghidra.h"
extern u8 FN f_1337_005c();
u8 FN x_3ce8_01a3(u8 n, u8 sides)
{
  u8 s = 0;
  while (n--) s += f_1337_005c((uint)sides) + 1;
  return s;
}
