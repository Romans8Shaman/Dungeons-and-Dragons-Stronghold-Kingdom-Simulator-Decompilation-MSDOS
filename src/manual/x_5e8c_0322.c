/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FAR g_04e4;
extern u16 FN f_1337_003e();
extern int FN f_5e8c_01a9();

void FN x_5e8c_0322(u8 FAR *obj, u16 a, u16 b, u8 c)
{
  u16 r = f_1337_003e(g_04e4, *(u16 FAR*)(obj + 1), *(u16 FAR*)(obj + 3));
  f_5e8c_01a9(g_04e4, a, b, (r & 0xff00) | c);
}
