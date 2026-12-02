/* sks: ret=ax near=0 */
/* r16: 1 if unit p counts as protected: kind byte 0x25 < 2 and (flag 4 in word 0x2b, or
   kind 1, or byte 0x2a == 2 while g_8ff4 is set). */
#include "ghidra.h"
extern u8 FAR g_8ff4;
int FN x_73f0_1711(u8 FAR *p)
{
  if (p[0x25] < 2) {
    if ((*(u16 FAR*)(p + 0x2b) & 4) || p[0x25] == 1) return 1;
    if (p[0x2a] == 2 && g_8ff4) return 1;
  }
  return 0;
}
