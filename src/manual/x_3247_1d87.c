/* sks: ret=al near=0 args=--plant r0=4,a17330=0-d2,a17332=0-13,a17341=0-1,f177400834=5 */
/* r16z: is unit k (s_0726 + k*0x34) clear to stand where it is? Off the play band (y +2 >=
   0x14 unless +0x25 == 1, or x outside 0..0xd2) -> 1. Else its current frame (frame table +0x13,
   index +0x12) has half-width +0x17: the columns (x -/+ w) / 2 clamped to 0..0x68 in row y/2
   (clamped 0..8) of the two occupancy layers (s_0726 + 0x8fa / 0x963 for side 0, 0x4e0 / 0x549
   for side +0x11 != 0; 0x69 bytes per row) must all hold k + 1, else 0. An empty span is reported
   with f_12ce_0020(0x25).
   Test header: --plant makes it unit 4 at a real position (x 0..0xd2, y 0..0x13, side 0/1, frame 0)
   and fills its layer cells (s_0726 + 0x4e0, 0x834 bytes) with its id + 1 = 5, so the full-match
   paths and second-layer loops run (without it the first compare always failed). */
#include "ghidra.h"
extern char FAR s_0726[];
extern int FN f_12ce_0020();
#define LAYER(row, i, off) (((u8 FAR*)s_0726)[(row) * 0x69 + (i) + (off)])
u8 FN x_3247_1d87(u8 k)
{
  u8 FAR * volatile u;
  u8 FAR * volatile fr;
  u8 FAR * volatile tbl;
  volatile int lo;
  volatile int row;
  int hi;
  int i;
  u = (u8 FAR*)s_0726 + (u16)k * 0x34;
  if ((*(int FAR*)(u + 2) >= 0x14 && u[0x25] != 1) || *(int FAR*)u > 0xd2 || *(int FAR*)u < 0) return 1;
  tbl = *(u8 FAR* FAR*)(u + 0x13);
  fr = *(u8 FAR* FAR*)(tbl + (u16)u[0x12] * 4);
  row = *(int FAR*)(u + 2) >> 1;
  if (row < 0) row = 0;
  if (row >= 9) row = 8;
  lo = (*(int FAR*)u - *(int FAR*)(fr + 0x17)) >> 1;
  hi = (*(int FAR*)u + *(int FAR*)(fr + 0x17)) >> 1;
  if (lo < 0) lo = 0;
  if (hi < 0) hi = 0;
  if (lo >= 0x69) lo = 0x68;
  if (hi >= 0x69) hi = 0x68;
  if (hi < lo) f_12ce_0020(0x25);
  if (u[0x11] == 0) {
    for (i = lo; i <= hi; i++) if ((int)k + 1 != LAYER(row, i, 0x8fa)) return 0;
    for (i = lo; i <= hi; i++) if ((int)k + 1 != LAYER(row, i, 0x963)) return 0;
  } else {
    for (i = lo; i <= hi; i++) if ((int)k + 1 != LAYER(row, i, 0x4e0)) return 0;
    for (i = lo; i <= hi; i++) if ((int)k + 1 != LAYER(row, i, 0x549)) return 0;
  }
  return 1;
}
