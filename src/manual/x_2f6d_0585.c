/* sks: ret=dxax near=0 args=--budget 2000000 */
/* r16: finds the 0x13-byte record (a, b) in the table at s_07f8 (g_0881 entries) and returns
   a far pointer to it, or to the default record at DGROUP:086e. */
#include "ghidra.h"
extern char FAR s_07f8[];
extern uint FAR g_0881;
void FAR * FN x_2f6d_0585(int a, int b)
{
  uint i;
  for (i = 0; i < g_0881; i++)
    if (*(int FAR*)(s_07f8 + i * 0x13) == a && *(int FAR*)(s_07f8 + i * 0x13 + 2) == b)
      return s_07f8 + i * 0x13;
  return MK_DG(0x86e);
}
