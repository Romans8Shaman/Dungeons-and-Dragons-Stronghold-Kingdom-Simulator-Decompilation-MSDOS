/* sks: ret=void near=0 */
/* r16z: show text s page by page in the message box of video segment vseg. With g_7144
   set only the box is cleared (f_12a6_0043(0x1d, 0x9c, 0xcf, 0xc7, 0xa000, vseg), unless vseg is
   a000). Else g_00d9 = 1, g_0430 = vseg, g_898a = *g_015b; the box background is restored from
   g_8a01 (f_12d3_002a at 0xc31d); then from line y = 0x9c (g_042e, x g_042c = 0x1d) while
   y + 9 <= 0xc7: n = f_20bf_050a(s, g_8a25, 0xcf, 0xed) (one wrapped line), and when that was
   the rest of s (strlen f_0000_2d9b(s) <= n) f_1337_006b() and stop; else s += n, y += 0xb.
   Register mirror: vseg in DI and n in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR g_7144;
extern volatile u8 FAR g_00d9;
extern volatile u16 FAR g_0430;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern u16 FAR * FAR g_015b;
extern volatile u16 __near g_898a;
extern volatile u16 __near g_898c;
extern void FAR * FAR g_8a01;
extern void FAR * FAR g_8a25;
extern int FN f_12a6_0043();
extern int FN f_12d3_002a();
extern u16 FN f_20bf_050a();
extern u16 FN f_0000_2d9b();
extern int FN f_1337_006b();
void add_s_si(void);   /* add [bp+6],si */
#pragma aux add_s_si = 0x01 0x76 0x06 modify exact [];
void FN x_20bf_08ef(char FAR * volatile s, volatile u16 vseg)
{
  rm_save_sidi();
  rm_set_di(vseg);
  if (g_7144 != 0) {
    if (vseg != 0xa000) f_12a6_0043(0x1d, 0x9c, 0xcf, 0xc7, 0xa000, vseg);
    rm_rest_sidi();
    return;
  }
  g_00d9 = 1;
  g_0430 = vseg;
  g_898c = g_015b[1];
  g_898a = g_015b[0];
  f_12d3_002a((rm_set_dx(g_898a), g_8a01), 0xc31d, vseg);
  g_042c = 0x1d;
  g_042e = 0x9c;
  while (g_042e + 9 <= 0xc7) {
    rm_set_si(f_20bf_050a(s, g_8a25, 0xcf, 0xed));
    if (f_0000_2d9b(s) <= rm_get_si()) {
      f_1337_006b();
      break;
    }
    add_s_si();
    g_042c = 0x1d;
    g_042e += 0xb;
  }
  rm_rest_sidi();
}
