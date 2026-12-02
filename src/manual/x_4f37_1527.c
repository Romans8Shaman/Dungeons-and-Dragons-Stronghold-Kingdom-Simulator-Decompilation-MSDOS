/* sks: ret=dxax near=0 */
/* r16s: wrapper: f_4f37_1398(a, b, c, d, e, &flag) with a local byte flag = 0; DX:AX passes through. */
#include "ghidra.h"
extern u32 FN f_4f37_1398();
u32 FN x_4f37_1527(int a, int b, int c, int d, int e)
{
  u8 flag = 0;
  return f_4f37_1398(a, b, c, d, e, (u8 FAR*)&flag);
}
