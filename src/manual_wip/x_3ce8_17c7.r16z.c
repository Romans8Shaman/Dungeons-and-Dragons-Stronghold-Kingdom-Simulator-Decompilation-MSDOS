/* sks: ret=dxax near=0 */
/* r16z: show the map screen for view a: f_1315_0020, f_12bb_0039, f_12f8_002a; DGROUP
   0x7a6 = 0xff, 0x8971 = page (0x8980), 0x8970 = 0x896f, 0x430 = 0xa000; f_3ce8_1bee(a) - its
   argument word has AH = high byte of DGROUP's segment, and DX = DGROUP's segment, as the original
   leaves them; then, when DGROUP byte 0x4926 is 0, f_13ac_003e and f_13d5_0089. Address taken:
   returns f_13d5_0089's DX:AX, else AX = byte 0x4926 and DX = f_3ce8_1bee's DX. */
#include "ghidra.h"
extern void FN f_1315_0020();
extern void FN f_12bb_0039();
extern void FN f_12f8_002a();
extern u32 FN f_3ce8_1bee();
extern void FN f_13ac_003e();
extern u32 FN f_13d5_0089();
void set_dx(u16 v);
#pragma aux set_dx = parm [dx] modify exact [];
void set_ax(u16 v);
#pragma aux set_ax = parm [ax] modify exact [];
#define B(o) (*(u8 FAR*)MK_DG(o))
u32 FN x_3ce8_17c7(u8 a)
{
  u32 r;
  f_1315_0020();
  f_12bb_0039();
  f_12f8_002a();
  B(0x7a6) = 0xff;
  B(0x8971) = B(0x8980);
  B(0x8970) = B(0x896f);
  *(u16 FAR*)MK_DG(0x430) = 0xa000;
  set_dx(DGSEG);
  r = f_3ce8_1bee((DGSEG & 0xff00) | a);
  if (B(0x4926)) return (r & 0xffff0000UL) | B(0x4926);
  set_ax(0);                     /* AX = the tested byte (0), seen by f_13ac_003e */
  f_13ac_003e();
  return f_13d5_0089();
}
