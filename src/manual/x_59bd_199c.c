/* sks: ret=dxax near=0 */
/* r16z: redraw the screen frame: f_12bb_0039, f_12f8_002a, copy the current page byte
   (DGROUP 0x8980) to 0x8971 and 0x896f to 0x8970, draw the pictures at 0x89b9 and 0x89bd at
   0xa000:e249 (f_12d3_002a), f_132e_0020, then the pictures at 0x89b9 and 0x89c1 the same way, and
   finish with f_59bd_18c6. Address taken: returns f_59bd_18c6's DX:AX. */
#include "ghidra.h"
extern void FN f_12bb_0039();
extern void FN f_12f8_002a();
extern void FN f_12d3_002a();
extern void FN f_132e_0020();
extern u32 FN f_59bd_18c6();
#define B(o) (*(u8 FAR*)MK_DG(o))
#define W(o) (*(u16 FAR*)MK_DG(o))
/* the callees see DX: the original leaves DGROUP's segment there before the first drawing call */
void set_dx(u16 v);
#pragma aux set_dx = parm [dx] modify exact [];
u32 FN x_59bd_199c(void)
{
  f_12bb_0039();
  f_12f8_002a();
  B(0x8971) = B(0x8980);
  B(0x8970) = B(0x896f);
  set_dx(DGSEG);
  f_12d3_002a(W(0x89b9), W(0x89b9 + 2), 0xe249, 0xa000);
  f_12d3_002a(W(0x89bd), W(0x89bd + 2), 0xe249, 0xa000);
  f_132e_0020();
  f_12d3_002a(W(0x89b9), W(0x89b9 + 2), 0xe249, 0xa000);
  f_12d3_002a(W(0x89c1), W(0x89c1 + 2), 0xe249, 0xa000);
  return f_59bd_18c6();
}
