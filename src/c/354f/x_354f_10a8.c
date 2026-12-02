/* sks: ret=dxax near=0 */
/* r16q: wrapper: f_354f_0706(a, b, c, d, e, 1); the callee's DX:AX passes through. */
#include "ghidra.h"
extern u32 FN f_354f_0706();
u32 FN x_354f_10a8(int a, int b, int c, int d, int e)
{
  return f_354f_0706(a, b, c, d, e, 1);
}
