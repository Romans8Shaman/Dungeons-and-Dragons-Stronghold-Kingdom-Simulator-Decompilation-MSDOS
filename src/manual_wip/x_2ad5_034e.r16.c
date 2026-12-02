/* sks: ret=al near=0 */
/* r16: 1 if an enabled input device reports activity: g_07ad gates f_12a6_00bb (AL != 0),
   g_07ac gates f_12a6_00b1 (AX == 1). */
#include "ghidra.h"
extern u8 FAR g_07ad;
extern u8 FAR g_07ac;
extern u8 FN f_12a6_00bb();
extern int FN f_12a6_00b1();
u8 FN x_2ad5_034e(void)
{
  if (g_07ad && f_12a6_00bb()) return 1;
  if (g_07ac && f_12a6_00b1() == 1) return 1;
  return 0;
}
