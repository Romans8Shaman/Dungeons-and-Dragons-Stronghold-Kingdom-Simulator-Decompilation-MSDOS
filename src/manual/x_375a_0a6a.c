/* sks: ret=void near=0 */
#include "ghidra.h"
extern char FAR s_0ef4[];
extern int FN f_0000_2666();

void FN x_375a_0a6a(void)
{
  int i;
  f_0000_2666((char FAR*)(s_0ef4 + 0x880), 0, 0x220);
  for (i = 0; i < 0x220; i++)
    ((u32 FAR*)(s_0ef4 + 0xaa0))[i] = 0x7fffffffUL;
}
