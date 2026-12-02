/* sks: ret=void near=0 args=--budget 6000000 */
/* r16p: clear the position (words +0, +2) of every owned record (byte 0x1a != 0xff) whose
   type (byte 0x0d) has a non-zero flag in table s_095d:26d6 (stride 0x95). The r7 C read byte 0x0d
   through DS and the table through g_908e's segment (found by hand-reading). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern char FAR s_095d[];
void FN x_5c75_02ab(void)
{
  uint i;
  for (i = 0; i < g_9097; i++) {
    if (g_908e[i * 0x37 + 0x1a] == 0xff) continue;
    if (s_095d[(u16)((u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26d6)] == 0) continue;
    *(volatile int FAR*)(g_908e + i * 0x37) = 0;
    *(volatile int FAR*)(g_908e + i * 0x37 + 2) = 0;
  }
}
