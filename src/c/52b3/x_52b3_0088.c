/* sks: ret=ax near=0 */
#include "ghidra.h"
#define A(o) (*(u8 FAR* FAR*)((o) + 0x1d))
#define B(o) (*(u8 FAR* FAR*)((o) + 0x17))
/* level value b[0xf] capped by kind a[0x46]: 4 -> 12, 5 -> 10, 6 -> 8. Callers use AL only. */
u8 FN x_52b3_0088(u8 FAR *obj)
{
  if (A(obj)[0x46] == 4 && B(obj)[0xf] > 0xc) return 0xc;
  if (A(obj)[0x46] == 5 && B(obj)[0xf] > 0xa) return 0xa;
  if (A(obj)[0x46] == 6 && B(obj)[0xf] > 8) return 8;
  return B(obj)[0xf];
}
