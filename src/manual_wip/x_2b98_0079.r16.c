/* sks: ret=al near=0 */
/* r16: 1 (blocked) when the unit is high up (p[1] > 20) without flag 0x25 == 1, or its x
   (p[0]) is outside 0..210; otherwise asks f_1408_002a. */
#include "ghidra.h"
extern u8 FN f_1408_002a();
u8 FN x_2b98_0079(int FAR *p)
{
  if (p[1] > 0x14 && *((u8 FAR*)p + 0x25) != 1) return 1;
  if (p[0] > 0xd2 || p[0] < 0) return 1;
  return f_1408_002a(p);
}
