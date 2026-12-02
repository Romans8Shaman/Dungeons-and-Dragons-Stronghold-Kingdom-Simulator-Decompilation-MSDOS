/* sks: ret=void near=0 */
/* r16: walks the far linked list at g_47fa (next at +9) and stores in g_9266 the lowest
   segment of the blocks the nodes own (far pointer at +0x11), or 0xffff if none. */
#include "ghidra.h"
extern u8 FAR * FAR g_47fa;
extern u16 FAR g_9266;
void FN x_375a_1133(void)
{
  u16 lo = 0xffff;
  u8 FAR *n;
  for (n = g_47fa; n; n = *(u8 FAR* FAR*)(n + 9)) {
    if (*(void FAR* FAR*)(n + 0x11) && *(u16 FAR*)(n + 0x13) < lo) lo = *(u16 FAR*)(n + 0x13);
  }
  g_9266 = lo;
}
