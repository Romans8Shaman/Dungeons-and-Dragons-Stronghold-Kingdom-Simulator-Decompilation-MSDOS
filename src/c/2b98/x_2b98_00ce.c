/* sks: ret=al near=0 */
#include "ghidra.h"
extern char FAR s_0726[];
#define S0726(x) (((u8 FAR*)s_0726)[(u16)(x)])
extern u8 FAR g_8ffe;           /* highest valid unit id */
extern char FN f_2b98_00b7(u8 FAR *id);

/* Looks for an enemy unit in the two 10x0x69 cell grids (s_0726+0x8fa and +0x4e0)
   in the band in front of unit *p. The scan walks columns from a to c and, per column,
   rows row, row-1, row+1, row-2, row+2 ... up to the range in the unit type (q+0x23).
   A hit in the first grid must also pass f_2b98_00b7. Returns the id (also in *out), or 0. */
u8 FN x_2b98_00ce(int FAR *p, u8 FAR *out)
{
  char side, dir, e;
  int FAR *ent;
  char FAR *q;
  int row, a, c, k, s;
  u8 v;

  if (p[1] > 0x14) { *out = 0; return 0; }
  side = *((char FAR*)p + 0x2f);
  ent = ((int FAR* FAR*)*(void FAR* FAR*)((char FAR*)p + 0x13))[*((u8 FAR*)p + 0x12)];
  row = p[1] >> 1;
  if (row < 0) row = 0;
  if (row > 9) row = 9;
  q = *(char FAR* FAR*)((char FAR*)p + 0x1d);
  if (*((char FAR*)p + 0xf) == 0) {
    dir = 1;
    a = (((int)q[0x21] + *(int FAR*)((char FAR*)ent + 0x17) + p[0]) >> 1) - 1;
    c = a + (((int)q[0x22] - (int)q[0x21]) >> 1);
  } else {
    dir = -1;
    a = ((-(int)q[0x21] - *(int FAR*)((char FAR*)ent + 0x17) + p[0]) >> 1) + 1;
    c = a - (((int)q[0x22] - (int)q[0x21]) >> 1);
  }
  if (a < 0) a = 0;
  if (c < 0) c = 0;
  if (a >= 0x69) a = 0x68;
  if (c >= 0x69) c = 0x68;
  for (;;) {
    for (k = 0; k <= (q[0x23] >> 1); k++) {
      for (e = -1; (e <= 1 && k != 0) || (e == -1 && k == 0); e += 2) {
        s = row + k * e;
        if (s < 0 || s >= 10) continue;
        v = S0726(s * 0x69 + a + 0x8fa);
        if (v != 0 && v <= g_8ffe && (char)S0726(v * 0x34 - 0x34 + 0x2f) != side
            && S0726(v * 0x34 - 0x34 + 0x24) == 0) {
          *out = v;
          if (f_2b98_00b7(out)) return *out;
        }
        v = S0726(s * 0x69 + a + 0x4e0);
        if (v != 0 && v <= g_8ffe && (char)S0726(v * 0x34 - 0x34 + 0x2f) != side
            && S0726(v * 0x34 - 0x34 + 0x24) == 0) {
          *out = v;
          return *out;
        }
      }
    }
    if (a == c) break;
    a += dir;
  }
  *out = 0;
  return 0;
}
