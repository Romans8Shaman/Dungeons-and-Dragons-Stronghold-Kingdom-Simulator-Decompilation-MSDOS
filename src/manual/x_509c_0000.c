/* sks: ret=void near=0 */
#include "ghidra.h"
extern u8 FAR g_5dc8[];
extern u32 FAR g_9203[];
extern u32 FN f_1337_0043();

void FN x_509c_0000(void)
{
  int i;
  for (i = 0; i < 3; i++)
    g_9203[i] = f_1337_0043((u16)g_5dc8[i] << 2, 0);
}
