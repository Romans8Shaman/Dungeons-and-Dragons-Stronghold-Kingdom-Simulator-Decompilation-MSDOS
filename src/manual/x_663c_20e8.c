/* sks: ret=al near=0 */
/* r16z: look up to 3 cells left of *x (row g_899d) for an object: for d = 0..3,
   o = f_663c_0121(*x - d, g_899d); if o != 0 and the object type's reach s_095d:(o*0x27 + 0x11b) is
   > d, *x -= d and return o; an object out of reach returns 0. 0 if none. */
#include "ghidra.h"
extern volatile u16 FAR g_899d;
extern char FAR s_095d[];
extern u8 FN f_663c_0121();
u8 FN x_663c_20e8(int FAR *x)
{
  volatile u8 o;
  volatile u8 d;
  for (d = 0; d < 4; d++) {
    o = f_663c_0121(*x - d, g_899d);
    if (o != 0) {
      if ((u8)s_095d[(u16)o * 0x27 + 0x11b] > d) *x -= d;
      else o = 0;
      return o;
    }
  }
  return 0;
}
