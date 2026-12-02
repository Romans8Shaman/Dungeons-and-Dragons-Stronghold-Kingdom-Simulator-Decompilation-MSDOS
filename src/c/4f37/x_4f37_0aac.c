/* sks: ret=ax near=0 */
/* r16z: draw item i (< 0xfa, signed) of the far-pointer array a: f_4f37_0813(0xeb,
   i*14 + 0x3c, a[i]). As in the original: the two coordinates are in the 4-byte local
   (x at bp-2, y at bp-4), i is in SI saved below it. */
#include "ghidra.h"
extern u16 FN f_4f37_0813();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x0a modify exact [];
u16 si_val(void);
#pragma aux si_val = value [si] modify exact [];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
struct fr { int y; int x; };          /* y at bp-4, x at bp-2 */
u16 FN x_4f37_0aac(void FAR * FAR *a, int i)
{
  volatile struct fr f;
  save_si();
  ld_si();
  if ((int)si_val() < 0xfa) {
    f.x = 0xeb;
    f.y = (int)si_val() * 14 + 0x3c;
    f_4f37_0813(f.x, f.y, a[si_val()]);
  }
  rest_si();
  return rd_ax();
}
