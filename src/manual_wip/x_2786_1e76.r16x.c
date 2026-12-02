/* sks: ret=void near=0 */
/* r16x: draw into an off-screen buffer: allocate 0xfa0f bytes (f_1337_0043), point the screen
   segment DGROUP 0x466 at it (segment from f_12cb_0025), run f_12de_0020 / f_2786_1f99 / f_12de_0025 /
   f_2786_0313 on the DGROUP 0x45e object and f_12de_0043, restore 0x466 = 0xa000 and free the
   buffer (f_1337_0070). The locals live in a frame laid out like the original's (bp-6 = segment,
   bp-4 = buffer), not in SI/DI: the mouse call in f_12de_0043 sees the caller's SI/DI, and the
   allocated buffer can overlap the frame. */
#include "ghidra.h"
extern void FAR * FN f_1337_0043();
extern void FAR * FN f_12cb_0025();
extern void FN f_12de_0020(), f_12de_0025(), f_12de_0043(), f_2786_1f99(), f_2786_0313(), f_1337_0070();
void FN x_2786_1e76(void)
{
  volatile u16 fr[3];
  void FAR *p = f_1337_0043(0xfa0fUL);
  fr[1] = (u16)(u32)p; fr[2] = (u16)((u32)p >> 16);
  fr[0] = (u16)((u32)f_12cb_0025(MK_FP(fr[2], fr[1])) >> 16);
  *(u16 FAR*)MK_DG(0x466) = fr[0];
  f_12de_0020(MK_DG(0x45e));
  f_2786_1f99();
  f_12de_0025(MK_DG(0x45e));
  f_2786_0313(MK_DG(0x45e));
  f_12de_0043();
  *(u16 FAR*)MK_DG(0x466) = 0xa000;
  f_1337_0070(MK_FP(fr[2], fr[1]));
}
