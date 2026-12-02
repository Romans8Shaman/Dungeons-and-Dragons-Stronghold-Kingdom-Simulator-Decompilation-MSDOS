/* sks: ret=void near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a05;   /* 0x94 x 0x3c byte map */
void FN x_2463_237a(int x, int y, u8 v)
{
  if (x >= 0x94 || x < 0 || y >= 0x3c || y < 0) return;
  (g_8a05 + y * 0x94)[x] = v;
}
