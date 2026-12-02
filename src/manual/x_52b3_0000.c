/* sks: ret=al near=0 */
/* r16: rank character for a unit of type 4/5/6 (type record at +0x1d, byte 0x46) at level
   >= 12/10/8 (record at +0x17, byte 0xf): level + 0x37 / + 0x39 / + 0x39; otherwise '0'. */
#include "ghidra.h"
u8 FN x_52b3_0000(u8 FAR *p)
{
  u8 FAR *t = *(u8 FAR* FAR*)(p + 0x1d);
  u8 FAR *r = *(u8 FAR* FAR*)(p + 0x17);
  if (t[0x46] == 4 && r[0xf] >= 0xc) return r[0xf] + 0x37;
  if (t[0x46] == 5 && r[0xf] >= 0xa) return r[0xf] + 0x39;
  if (t[0x46] == 6 && r[0xf] >= 8) return r[0xf] + 0x39;
  return 0x30;
}
