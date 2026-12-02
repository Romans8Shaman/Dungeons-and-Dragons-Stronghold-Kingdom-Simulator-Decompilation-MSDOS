/* sks: ret=al near=0 */
/* r16: 1 if the unit's type (byte 0x46 of the type record at +0x1d) is 4, 5 or 6 and its
   level (byte 0xf of the record at +0x17) is at least 12, 10 or 8 respectively. */
#include "ghidra.h"
u8 FN x_52b3_013d(u8 FAR *p)
{
  u8 FAR *t = *(u8 FAR* FAR*)(p + 0x1d);
  u8 FAR *r = *(u8 FAR* FAR*)(p + 0x17);
  if (t[0x46] == 4 && r[0xf] >= 0xc) return 1;
  if (t[0x46] == 5 && r[0xf] >= 0xa) return 1;
  if (t[0x46] == 6 && r[0xf] >= 8) return 1;
  return 0;
}
