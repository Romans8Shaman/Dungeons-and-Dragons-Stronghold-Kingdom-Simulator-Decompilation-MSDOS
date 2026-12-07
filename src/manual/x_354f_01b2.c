/* sks: ret=void near=0 */
/* r16z continuation: DX at the f_12d3_002a call must be the blit offset (the original
   computes it last into DX); Watcom left the g_8b75 offset in DX — rm_set_dx pins it.
   r16z: open the menu cursor box. g_896c = 0, g_897b = 0, g_015f = 1. Position: slot
   g_8980 == 0 -> (x, y) = (3, 0xb0), else (0x16, g_8980 * 15 + 0xb). Free the old save buffer
   g_0434 (f_1337_0070) if set; g_0434 = f_12d3_0020(0xa000:0, x, y, x + 0xd, y + 9) (save the
   screen area); f_12d3_002a(g_8b75, y * 320 + x, 0xa000) (draw). If !g_00e8:
   f_12f8_002f(0, 1, f_12bb_002a(x)). */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR g_896c, g_897b, g_015f, g_8980;
extern volatile u16 FAR g_897c, g_897e, g_00e8;
extern void FAR * volatile FAR g_0434;
extern void FAR * volatile FAR g_8b75;
extern int FN f_1337_0070();
extern void FAR * FN f_12d3_0020();
extern int FN f_12d3_002a();
extern int FN f_12bb_002a();
extern int FN f_12f8_002f();
/* The original pushes f_12d3_002a's args from memory with DX = the blit offset
   (imul sequence) and AX = BX = the DGROUP segment; Watcom's call setup loads the
   g_8b75 far pointer into DX:AX after any pin, so the whole push sequence is
   replicated here and AX/BX are pinned after it. */
void push002a(void);
#pragma aux push002a = 0x68 0x00 0xa0 0xa1 0x7c 0x89 0xba 0x40 0x01 0xf7 0xea \
  0x8b 0x16 0x7e 0x89 0x03 0xd0 0x52 0xff 0x36 0x77 0x8b 0xff 0x36 0x75 0x8b \
  modify exact [ax dx sp];
void set_ax_bx(u16 a, u16 b);
#pragma aux set_ax_bx = "" parm [ax] [bx] modify exact [];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];
void FN x_354f_01b2(void)
{
  g_896c = 0;
  g_897b = 0;
  g_015f = 1;
  if (g_8980 == 0) { g_897e = 3; g_897c = 0xb0; }
  else { g_897e = 0x16; g_897c = (u16)g_8980 * 15 - 0xf + 0x1a; }
  if (g_0434 != 0) f_1337_0070(g_0434);
  g_0434 = f_12d3_0020((void FAR*)MK_FP(0xa000, 0), g_897e, g_897c, g_897e + 0xd, g_897c + 9);
  push002a(); set_ax_bx((u16)((u32)(void FAR*)g_897c >> 16), (u16)((u32)(void FAR*)g_897c >> 16)); f_12d3_002a(); drop8();
  if (g_00e8 == 0) f_12f8_002f(0, 1, f_12bb_002a(g_897e));
}
