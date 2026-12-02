/* sks: ret=dxax near=0 */
/* r16s: wrapper: f_456d_184e(a, b, c, d, e, f, 1) (a and f are bytes); the callee's DX:AX passes through. */
#include "ghidra.h"
extern u32 FN f_456d_184e();
u32 FN x_456d_1e87(int a, int b, int c, int d, int e, int f)
{
  return f_456d_184e(a, b, c, d, e, f, 1);
}
