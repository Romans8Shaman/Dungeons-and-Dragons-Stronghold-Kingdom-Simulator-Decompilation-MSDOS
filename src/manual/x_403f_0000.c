/* sks: ret=ax near=0 args= */
/* r16z: can a building go on map cell (x, y)? Off the 148x60 map (x+1 >= 0x94, y+1 >= 0x3c,
   or negative) -> reason g_8f90 = 2, false; cell or the cell below has wall bits (word & 3 in far
   g_8a09, 0x128 bytes per row) -> reason 1, false; height bytes (far g_8a05, 0x94 per row) at
   (x, y+1) and (x+1, y+1) differ by < 9 -> reason 3, true; else false. The result is AL; AH is
   what the original leaves there (the DGROUP segment's high byte after mov ax,DGROUP, or the
   difference's high byte), kept so the whole AX matches. */
#include "ghidra.h"
extern u16 FAR * volatile FAR g_8a09;
extern char FAR * volatile FAR g_8a05;
extern volatile u8 FAR g_8f90;
u16 FN x_403f_0000(int x, int y)
{
  int a, b, lo, hi;
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) {
    g_8f90 = 2;
    return DGSEG & 0xff00;
  }
  if ((g_8a09[y * 0x94 + x] & 3) || (*(u16 FAR*)((u8 FAR*)g_8a09 + y * 0x128 + x * 2 + 0x128) & 3)) {
    g_8f90 = 1;
    return DGSEG & 0xff00;
  }
  a = g_8a05[y * 0x94 + x + 0x94];
  b = g_8a05[y * 0x94 + x + 0x95];
  lo = a; hi = a;
  if (b < lo) lo = b;
  if (b > hi) hi = b;
  if (hi - lo < 9) {
    g_8f90 = 3;
    return (DGSEG & 0xff00) | 1;
  }
  return (hi - lo) & 0xff00;
}
