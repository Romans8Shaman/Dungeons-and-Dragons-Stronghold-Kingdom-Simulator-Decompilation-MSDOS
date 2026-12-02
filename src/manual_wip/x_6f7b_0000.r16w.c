/* sks: ret=dxax near=0 */
/* r16t: fills the 34-entry DGROUP far-pointer table at 0x9390. With flag set, entry i =
   f_134c_003e(name[i], 0), where name[] is a local copy of the 34 far pointers at DS:0x822c;
   else entry i = f_13ed_0020(). DX:AX is the last callee result. */
#include "ghidra.h"
extern u32 FN f_134c_003e();
extern u32 FN f_13ed_0020();
u32 FN x_6f7b_0000(int flag)
{
  u8 FAR *name[34];
  u32 r = 0;
  u8 i;
  SCOPY(MK_DG(0x822c), (void FAR*)name, 0x88);
  for (i = 0; i < 0x22; i++) {
    if ((u8)flag) r = f_134c_003e(name[i], 0);
    else r = f_13ed_0020();
    ((u32 FAR*)MK_DG(0x9390))[i] = r;
  }
  return r;
}
