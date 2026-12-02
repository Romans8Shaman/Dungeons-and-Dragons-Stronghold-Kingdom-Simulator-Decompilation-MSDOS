/* sks: ret=al near=0 */
/* r15: hand-fixed (deep-suspect): g_8a09 is a FAR map grid (0x94 words per row). */
#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u8 FAR * FAR g_8a09;
extern int FN f_1379_0043();

u8 FN x_3247_288b(void)
{
  u16 acc = 0;
  int c = f_1379_0043(g_899f);
  u8 i;
  for (i = 0; i < 4; i++)
    acc |= *(u16 FAR*)(g_8a09 + g_899d * 0x128 + (u16)(c + i) * 2 - 4) & 0x3000;
  return acc == 0x3000;
}
