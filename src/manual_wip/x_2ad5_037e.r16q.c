/* sks: ret=ax near=0 */
/* r16q: 1 if flag g_07ac is set and f_12a6_00b1() returns 1, else 0 (AL). */
#include "ghidra.h"
extern volatile u8 FAR g_07ac;
extern int FN f_12a6_00b1();
u8 FN x_2ad5_037e(void)
{
  if (g_07ac != 0 && f_12a6_00b1() == 1) return 1;
  return 0;
}
