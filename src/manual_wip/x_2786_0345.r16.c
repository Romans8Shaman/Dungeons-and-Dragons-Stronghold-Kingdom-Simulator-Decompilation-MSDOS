/* sks: ret=void near=0 */
/* r16: draws rectangle p (x, y, w, h, word 4 = target segment) directly on the VGA screen
   (segment 0xa000) with f_12a6_0043, inside f_12de_0020/f_12de_0025 (mouse hide/show); the
   original target segment is restored afterwards. Borland keeps the saved segment in SI and the
   mouse interrupt in the callees sees SI, so the C keeps it there too. */
#include "ghidra.h"
extern void FN f_12de_0020();
extern void FN f_12de_0025();
extern void FN f_12a6_0043();
void save_to_si(int FAR *p);   /* mov si,es:[bx+8] */
#pragma aux save_to_si = 0x26 0x8b 0x77 0x08 parm [es bx] modify exact [si];
int saved(void);               /* the value kept in SI */
#pragma aux saved = value [si] modify exact [];
void FN x_2786_0345(int FAR *p)
{
  save_to_si(p);
  p[4] = 0xa000;
  f_12de_0020(p);
  f_12a6_0043(p[0], p[1], p[2], p[3], 0xa000, saved());
  f_12de_0025(p);
  p[4] = saved();
}
