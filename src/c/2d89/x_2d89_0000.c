/* sks: ret=void near=0 */
#include "ghidra.h"
extern u8 FAR g_0844;
extern u8 FAR g_9000;
extern u32 FAR g_9006;
extern volatile u32 FAR * FAR g_015b;
extern int FN f_12d3_002a();

/* next frame of a 6-frame animation, remembering the tick time */
void FN x_2d89_0000(void)
{
  if (g_0844 != 0) return;
  g_9006 = *g_015b;
  if (g_9000 >= 6) g_9000 = 0;
  f_12d3_002a(((u32 FAR*)MK_DG(0x901b))[g_9000], 0xdb93, 0xa000);
  g_9000++;
}
