/* sks: ret=al near=0 */
/* r16z: random hit test of unit p against kind (0..): a = *(p+0x17) (stats), b = *(p+0x1d);
   level = a[0x0f]; row = b[0x46] (0xff: row 0, and level halved when b[0x53] <= 3); walk the
   6-byte entries of table g_5aeb[row] (DS far pointers) while the entry's first byte is not 0xff
   and below level; v = entry[kind + 1]; for kind 3 with a[0x1a] != 0xff, v -= f_1356_005c(
   s_117a[a[0x1a]][0x2b]). Returns 1 unless (u8)f_1337_005c(0x14) + 1 < (signed)v.
   Locals as one struct in the original's frame layout. */
#include "ghidra.h"
extern u8 FAR * volatile __near g_5aeb[];
extern u8 FAR * volatile FAR s_117a[];
extern u8 FN f_1356_005c();
extern u8 FN f_1337_005c();
#define A (*(u8 FAR * volatile FAR*)(p + 0x17))
#define B (*(u8 FAR * volatile FAR*)(p + 0x1d))
u8 FN x_4d16_1c94(u8 FAR * volatile p, volatile u8 kind)
{
  volatile struct { u8 pad; s8 v; u8 row; u8 lvl; u8 FAR *e; } L;
  L.lvl = A[0xf];
  L.row = B[0x46];
  L.e = g_5aeb[L.row];
  if (L.row == 0xff) {
    L.row = 0;
    if (B[0x53] <= 3) L.lvl >>= 1;
  }
  L.e = g_5aeb[L.row];
  while (*L.e != 0xff && *L.e < L.lvl) L.e += 6;
  L.v = L.e[kind + 1];
  if (kind == 3 && A[0x1a] != 0xff)
    L.v -= f_1356_005c(s_117a[A[0x1a]][0x2b]);
  if ((int)((u8)f_1337_005c(0x14) + 1) < (int)L.v) return 0;
  return 1;
}
