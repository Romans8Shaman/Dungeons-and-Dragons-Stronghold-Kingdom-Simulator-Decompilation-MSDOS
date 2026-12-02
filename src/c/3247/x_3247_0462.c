/* sks: ret=void near=0 */
#include "ghidra.h"
extern u32 FAR g_908a;
extern u32 FN f_1337_0043();   /* returns a far pointer / long in DX:AX */

void FN x_3247_0462(void)
{
  g_908a = f_1337_0043(0x3650, 0);
}
