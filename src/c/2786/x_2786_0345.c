/* sks: ret=ax near=0 */
/* r16z: copy a screen rectangle to the VGA page: with d's segment (word +8) saved in SI and
   set to 0xa000, f_12de_0020(d), f_12a6_0043(x, y, w, h, 0xa000, saved) (d words 0..6),
   f_12de_0025(d), then the segment is restored. SI as in the original (seen by the callees). */
/* Game test note (PROOF.md r16z part 13): with this C the demo shows the village screen variant
   f2f583afd3 instead of reference f03194d6dd (walking-unit positions only). The original EXE itself
   shows that exact frame (pixel-identical) at cycles=fixed 9000, so it is an animation-phase
   (timing) variant of the original, not a content change. */
#include "ghidra.h"
extern void FN f_12de_0020();
extern void FN f_12a6_0043();
extern u16 FN f_12de_0025();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
/* les bx,[bp+6]; mov si,es:[bx+8] */
void ld_si(void);
#pragma aux ld_si = 0xc4 0x5e 0x06 0x26 0x8b 0x77 0x08 modify exact [bx es];
/* les bx,[bp+6]; mov es:[bx+8],si */
void st_si(void);
#pragma aux st_si = 0xc4 0x5e 0x06 0x26 0x89 0x77 0x08 modify exact [bx es];
/* les bx,[bp+6]; mov word es:[bx+8],0a000h */
void set_vga(void);
#pragma aux set_vga = 0xc4 0x5e 0x06 0x26 0xc7 0x47 0x08 0x00 0xa0 modify exact [bx es];
/* push [bp+8]; push [bp+6] */
void push_d(void);
#pragma aux push_d = 0xff 0x76 0x08 0xff 0x76 0x06 modify exact [sp];
/* push si; push 0a000h; les bx,[bp+6]; push es:[bx+6]; (les) push es:[bx+4]; push es:[bx+2]; push es:[bx] */
void push_rect(void);
#pragma aux push_rect = 0x56 0x68 0x00 0xa0 0xc4 0x5e 0x06 0x26 0xff 0x77 0x06 0xc4 0x5e 0x06 \
    0x26 0xff 0x77 0x04 0xc4 0x5e 0x06 0x26 0xff 0x77 0x02 0xc4 0x5e 0x06 0x26 0xff 0x37 \
    modify exact [bx es sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void drop12(void);
#pragma aux drop12 = 0x83 0xc4 0x0c modify exact [sp];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
#pragma disable_message(202)
u16 FN x_2786_0345(u16 FAR *d)
{
  save_si();
  ld_si();
  set_vga();
  push_d(); f_12de_0020(); drop4();
  push_rect(); f_12a6_0043(); drop12();
  push_d(); f_12de_0025(); drop4();
  st_si();
  rest_si();
  return rd_ax();
}
