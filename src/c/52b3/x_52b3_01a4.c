/* sks: ret=void near=0 */
/* r16z: set up the palette pal for screen sc, picture k: start from the base palette
   (resource g_9284, f_1337_0020 + f_13c2_002f); if the screen has both a picture (+0x60 + k*4) and
   its palette (+0x78 + k*4), copy that palette's entries 1..0x4f (0xed bytes from +3) and
   0xa0..0xcf (0x90 bytes from +0x1e0) over it (memcpy 0000:261e). Apply it (f_12a6_011f) unless
   g_7144; if there is a picture, clear the frame (f_12a6_00f2) and draw it at (0x10, 0x0a) on page
   g_044a (f_12d3_0034).
   Parameters are volatile so Watcom needs no SI/DI: the callees' int 66h then sees the caller's
   SI/DI, as in the original (which never touches them). The picture pointer is passed as its
   two words, k*4 through AX (k4), not DX: the original leaves DX as f_12a6_00f2 returned it, and
   the callee's int sees it. */
#include "ghidra.h"
u16 k4(void);  /* mov al,[bp+0ah]; mov ah,0; shl ax,2 (k*4, through AX as in the original) */
#pragma aux k4 = 0x8a 0x46 0x0a 0xb4 0x00 0xc1 0xe0 0x02 value [ax] modify exact [ax];
/* k4; les bx,[bp+6]; add bx,ax; mov ax,es:[bx+f]; or ax,es:[bx+f+2]: pointer-is-set tests in AX
   only, as the original (Watcom would use DX, which the callees' ints see) */
u16 pic_nz(void);
#pragma aux pic_nz = 0x8a 0x46 0x0a 0xb4 0x00 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x47 0x60 0x26 0x0b 0x47 0x62 value [ax] modify exact [ax bx es];
u16 pal_nz(void);
#pragma aux pal_nz = 0x8a 0x46 0x0a 0xb4 0x00 0xc1 0xe0 0x02 0xc4 0x5e 0x06 0x03 0xd8 0x26 0x8b 0x47 0x78 0x26 0x0b 0x47 0x7a value [ax] modify exact [ax bx es];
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
void FN x_52b3_01a4(u8 FAR * volatile sc, volatile u8 k, u8 FAR * volatile pal)
{
  u8 FAR * volatile p;
  p = f_1337_0020(g_9284);
  f_13c2_002f(p, pal);
  if (pic_nz() != 0 && pal_nz() != 0) {
    p = f_1337_0020(PAL(sc, k));
    f_0000_261e(pal + 3, p + 3, 0xed);
    f_0000_261e(pal + 0x1e0, p + 0x1e0, 0x90);
  }
  if (g_7144 == 0) f_12a6_011f(pal);
  if (pic_nz() != 0) {
    f_12a6_00f2(0xf, 9, 0x83, 0x72, 0xec, 0xa000);
    f_12d3_0034(*(u16 FAR*)(sc + k4() + 0x60), *(u16 FAR*)(sc + k4() + 0x62), 0x10, 0xa, (char FAR*)g_044a, 0x10, 0);
  }
}
