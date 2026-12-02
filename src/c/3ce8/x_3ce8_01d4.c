/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FN f_3ce8_01a3();
extern u8 FN f_1337_005c();

/* roll six attributes (3d6-style + random(4)), capped at 18 */
void FN x_3ce8_01d4(u8 FAR *obj)
{
  u8 i, v, r;
  for (i = 0; i < 6; i++) {
    v = (u8)f_3ce8_01a3(3, 6);
    r = f_1337_005c(4);
    obj[0x29 + i] = v + r;
    if (obj[0x29 + i] >= 0x12) obj[0x29 + i] = 0x12;
  }
  obj[0x28] |= 0x20;
}
