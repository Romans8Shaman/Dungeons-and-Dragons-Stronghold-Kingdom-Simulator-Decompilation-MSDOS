/* sks: ret=void near=0 */
/* r16z: set up the palette pal for screen sc, picture k: start from the base palette
   (resource g_9284, f_1337_0020 + f_13c2_002f); if the screen has both a picture (+0x60 + k*4) and
   its palette (+0x78 + k*4), copy that palette's entries 1..0x4f (0xed bytes from +3) and
   0xa0..0xcf (0x90 bytes from +0x1e0) over it (memcpy 0000:261e). Apply it (f_12a6_011f) unless
   g_7144; if there is a picture, clear the frame (f_12a6_00f2) and draw it at (0x10, 0x0a) on page
   g_044a (f_12d3_0034). */
#include "ghidra.h"
extern void FAR * __near g_9284;
extern volatile u8 FAR g_7144;
extern char FAR g_044a[];
extern u8 FAR * FN f_1337_0020();
extern int FN f_13c2_002f();
extern int FN f_0000_261e();
extern int FN f_12a6_011f();
extern int FN f_12a6_00f2();
extern int FN f_12d3_0034();
#define PIC(sc, k) (*(void FAR* FAR*)((sc) + (u16)(k) * 4 + 0x60))
#define PAL(sc, k) (*(void FAR* FAR*)((sc) + (u16)(k) * 4 + 0x78))
void FN x_52b3_01a4(u8 FAR *sc, u8 k, u8 FAR *pal)
{
  u8 FAR * volatile p;
  p = f_1337_0020(g_9284);
  f_13c2_002f(p, pal);
  if (PIC(sc, k) != 0 && PAL(sc, k) != 0) {
    p = f_1337_0020(PAL(sc, k));
    f_0000_261e(pal + 3, p + 3, 0xed);
    f_0000_261e(pal + 0x1e0, p + 0x1e0, 0x90);
  }
  if (g_7144 == 0) f_12a6_011f(pal);
  if (PIC(sc, k) != 0) {
    f_12a6_00f2(0xf, 9, 0x83, 0x72, 0xec, 0xa000);
    f_12d3_0034(PIC(sc, k), 0x10, 0xa, (char FAR*)g_044a, 0x10, 0);
  }
}
/* PARKED r16z: default PASS but deep DIFFs: caller SI/DI leak into callee's int 66h (and later divergence/crash on random far data), same class as x_375a_075a. */
