/* sks: ret=void near=0 args= */
/* r16z: set the two diagonal-walkable bits of map cell (x, y) (words, far g_8a09, 0x128
   bytes per row) from the four surrounding height bytes h (far g_8a05, 0x94 per row): a = h(x,y),
   b = h(x+1,y), c = h(x,y+1), d = h(x+1,y+1). Cell bit 4 set: bit 0 if c, b, a are all 0;
   bit 1 if c, b, d are all 0. Bit 4 clear: bit 0 if a, d, c are 0; bit 1 if a, d, b are 0. Every byte is re-read after the first OR (they may alias the cell). */
#include "ghidra.h"
extern u16 volatile FAR * volatile FAR g_8a09;
extern char volatile FAR * volatile FAR g_8a05;
#define H(o) g_8a05[y * 0x94 + x + (o)]
#define CELL (*(u16 volatile FAR*)((u8 volatile FAR*)g_8a09 + y * 0x128 + x * 2))
void FN x_2463_2651(int x, int y)
{
  if (CELL & 4) {
    if (H(0x94) == 0 && H(1) == 0 && H(0) == 0) CELL |= 1;
    if (H(0x94) == 0 && H(1) == 0 && H(0x95) == 0) CELL |= 2;
  } else {
    if (H(0) == 0 && H(0x95) == 0 && H(0x94) == 0) CELL |= 1;
    if (H(0) == 0 && H(0x95) == 0 && H(1) == 0) CELL |= 2;
  }
}
