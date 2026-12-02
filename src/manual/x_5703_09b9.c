/* sks: ret=al near=0 */
/* r16: 1 if the four map cells left of building i (9-byte table at far g_8995) carry exactly
   the ownership bit (0x1000 << side, mask 0x3000) of unit k's side. */
#include "ghidra.h"
extern u8 FAR * FAR g_8995;
extern u8 FAR * FAR g_8a09;
extern char FAR s_117a[];
extern int FN f_1379_0043();
u8 FN x_5703_09b9(int i, u8 k)
{
  int x, y, j;
  u16 acc = 0;
  x = f_1379_0043(*(int FAR*)(g_8995 + i * 9 + 4));
  y = *(int FAR*)(g_8995 + i * 9 + 6);
  for (j = 0; j < 4; j++)
    acc |= *(u16 FAR*)(g_8a09 + y * 0x128 + (x + j) * 2 - 4) & 0x3000;
  return (u16)(0x1000 << (((u8 FAR* FAR*)s_117a)[k])[0x3f]) == acc;
}
