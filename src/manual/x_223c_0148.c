/* sks: ret=dxax near=0 */
/* r16q: wrapper: f_223c_0000(a, b, c, d, e, f, 10); the callee's DX:AX passes through. */
#include "ghidra.h"
extern u32 FN f_223c_0000();
u32 FN x_223c_0148(int a, int b, int c, int d, int e, int f)
{
  return f_223c_0000(a, b, c, d, e, f, 10);
}
