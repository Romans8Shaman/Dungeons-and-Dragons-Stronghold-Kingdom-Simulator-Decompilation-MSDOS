/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u16 FAR g_0432;
extern u8 FAR g_78e2;
extern u16 FAR g_938c;
extern u16 FAR g_938e;
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern int FN f_12f8_003e();
extern u8 FN f_240e_0415();

/* poll the mouse: buttons in the result, position into *px / *py.
   Volatile params/local keep Watcom out of SI/DI and give the original's
   frame (push bp / sub sp,2) so the first callee sees entry registers. */
u16 FN x_240e_0388(u16 FAR * volatile px, u16 FAR * volatile py)
{
  volatile u8 b;
  f_12f8_003e();
  if (g_0432 == 0) return 0;
  b = f_240e_0415();
  if (g_78e2 != 0) {
    *px = g_938e;
    *py = g_938c;
    b |= 1;
    g_78e2 = 0;
  } else {
    *px = g_8b8c;
    *py = g_8b8a;
  }
  return b;
}
