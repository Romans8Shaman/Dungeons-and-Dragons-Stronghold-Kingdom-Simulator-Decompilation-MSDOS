/* sks: ret=ax near=0 */
#include "ghidra.h"
extern int FAR g_899f;
extern int FAR g_899d;
extern u8 FAR * FAR g_8a05;
/* signed map byte at (x + g_899f, g_899d - y); 0 outside the map */
int FN x_2786_0000(int x, int y)
{
  if (x + g_899f >= 0x94 || x + g_899f < 0 || g_899d - y >= 0x3c || g_899d - y < 0) return 0;
  return (s8)*(g_8a05 + (g_899d - y) * 0x94 + x + g_899f);
}
