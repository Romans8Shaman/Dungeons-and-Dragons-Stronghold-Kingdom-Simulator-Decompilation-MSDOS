/* sks: ret=void near=0 */
/* r16z: show text s in the status box: rect r = copy of g_044a (f_0000_261e, 10 bytes)
   with x 0x13..0xd7 and y 0x9c..0xbe when g_26a8 == 1, else 0x75..(0x96 with g_7144, else 0xb2);
   g_00d9 = 1, g_0430 = a000; clear it from g_929c (f_12d3_0034(g_929c, 0, 0, &r, 0x10, 0));
   then from (0x13, y0) print wrapped lines n = f_12c4_002f(s, g_8a25, 0xd7, 0xed) until
   strlen(s) <= n (then f_1337_006b), s += n, y += 0x0b.
   Register mirror: n in SI as in the original; rect at the original's [bp-0ah]. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR g_044a[];
extern volatile u8 FAR g_26a8;
extern volatile u8 FAR g_7144;
extern volatile u8 FAR g_00d9;
extern volatile u16 FAR g_0430;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern void FAR * __near g_929c;
extern void FAR * FAR g_8a25;
extern int FN f_0000_261e();
extern u16 FN f_0000_2d9b();
extern u16 FN f_12c4_002f();
extern int FN f_12d3_0034();
extern int FN f_1337_006b();
void add_s_si(void);   /* add [bp+6],si */
#pragma aux add_s_si = 0x01 0x76 0x06 modify exact [];
u16 off_r(void);
#pragma aux off_r = 0x8d 0x46 0xf6 value [ax] modify exact [ax];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void FN x_52b3_24c2(char FAR * volatile s)
{
  volatile struct { u16 x0, y0, x1, y1, pad; } r;
  rm_save_si();
  f_0000_261e((void FAR*)&r, (char FAR*)g_044a, 0xa);
  if (g_26a8 == 1) { r.y0 = 0x9c; r.y1 = 0xbe; }
  else {
    r.y0 = 0x75;
    if (g_7144 != 0) r.y1 = 0x96;
    else r.y1 = 0xb2;
  }
  r.x0 = 0x13;
  r.x1 = 0xd7;
  g_00d9 = 1;
  g_0430 = 0xa000;
  f_12d3_0034(g_929c, 0, 0, off_r(), get_ss(), 0x10, 0);
  g_042c = 0x13;
  g_042e = r.y0;
  for (;;) {
    rm_set_si(f_12c4_002f(s, g_8a25, 0xd7, 0xed));
    if (f_0000_2d9b(s) <= rm_get_si()) {
      f_1337_006b();
      break;
    }
    add_s_si();
    g_042c = 0x13;
    g_042e += 0xb;
  }
  rm_rest_si();
}

/* PARKED r16z (new draft, box): register mirror applied; screen b12: scr_b12_x_52b3_24c2_deep.txt {'ok': 299, 'DIFF': 11, 'budget': 90} 95.4 ([55055, 52774], [('trace@2/22/22', [('call', 208818, (24705, 2799, 0, 0, 'STK', 36864, 16, 0)), ('int', 22, (29, 24705, 0, 36864, 9232, 2799, 0, 0)), ('call'
   Deep DIFFs are register values (DX) at ints inside the callees; not traced further. */
