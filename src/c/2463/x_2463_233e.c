/* sks: ret=ax near=0 */
/* r16t: map cell (x, y), x 0..0x93, y 0..0x3b, of the far grid g_8a05 (row 0x94 bytes).
   Out of range: AL=0 and AH keeps the caller's value; in range AH is the high byte of y*0x94. */
#include "ghidra.h"
extern u8 FAR * FAR g_8a05;
u16 get_ax(void);
#pragma aux get_ax = value [ax] modify exact [];
u16 FN x_2463_233e(int x, int y)
{
  u16 a = get_ax();
  u16 m;
  if (x >= 0x94 || x < 0 || y >= 0x3c || y < 0) return a & 0xff00;
  m = (u16)(y * 0x94);
  return (m & 0xff00) | g_8a05[(u16)(m + x)];
}
