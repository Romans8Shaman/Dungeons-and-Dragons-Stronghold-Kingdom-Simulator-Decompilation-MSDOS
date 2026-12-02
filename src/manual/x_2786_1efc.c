/* sks: ret=dxax near=0 args=--plant d440=0-100,d442=0-80,d444=1-40,d446=1-40,d45e=0-100,d460=0-80,d462=1-40,d464=1-40 */
/* r16z: redraw through an off-screen buffer: allocate 0xfa0f bytes (f_1337_0043), take its
   normalised segment (f_12cb_0025, DX) as the drawing segment of both screen descriptors (DGROUP
   0x448 and 0x466, the original keeps it in SI), draw with mode 0x898e = 0x22 (f_2786_0995) then
   0x23 (f_2786_0313 for the descriptors at 0x440 and 0x45e), point both back at the VGA segment
   0xa000 and free the buffer (f_1337_0070). Address taken: returns the free's DX:AX. */
/* Test header: the two screen descriptors (x, y, w, h at DGROUP 0x440 and 0x45e) are planted
   with random on-screen values per trial (x 0..0x100, y 0..0x80, w/h 1..0x40). Unplanted, the one
   differing trial was a stack-alias case (callee filter run r16z6: 1 exclusion, 0 DIFF). */
#include "ghidra.h"
extern u32 FN f_1337_0043();
extern u32 FN f_12cb_0025();
extern void FN f_2786_0995();
extern void FN f_2786_0313();
extern u32 FN f_1337_0070();
#define W(o) (*(u16 FAR*)MK_DG(o))
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void set_si(u16 v);
#pragma aux set_si = 0x8b 0xf0 parm [ax] modify exact [];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
/* pop si after the free (DX:AX kept) */
u32 rest_si_ret(void);
#pragma aux rest_si_ret = 0x5e value [dx ax] modify exact [sp];
void set_ax(u16 v);
#pragma aux set_ax = parm [ax] modify exact [];
void dx_si(void);
#pragma aux dx_si = 0x8b 0xd6 modify exact [dx];
/* f_2786_0995 starts with AX = DGROUP segment and DX = the buffer segment, as in the original */
u32 FN x_2786_1efc(void)
{
  void FAR * volatile b;
  save_si();                              /* the original: sub sp,4; push si */
  b = (void FAR*)f_1337_0043(0xfa0fUL);
  set_si((u16)(f_12cb_0025(b) >> 16));   /* callees run with the segment in SI */
  W(0x448) = get_si();
  W(0x466) = get_si();
  W(0x898e) = 0x22;
  dx_si(); set_ax(DGSEG);
  f_2786_0995();
  W(0x898e) = 0x23;
  f_2786_0313(MK_DG(0x440));
  f_2786_0313(MK_DG(0x45e));
  W(0x466) = 0xa000;
  W(0x448) = 0xa000;
  f_1337_0070(b);
  return rest_si_ret();
}
