/* sks: ret=ax near=0 args= */
/* r16z: is map object i (9-byte records, far g_8995) of a computer player free of walls?
   No owner (byte +2 == 0xff) or a human owner (player byte +0x3f set, players via far table
   s_117a) -> 0. Else x = f_1379_0043(word +4), y = word +6; true when none of the 4 map words
   (far g_8a09, 0x128 bytes per row) at (x-2 .. x+1, y) has bit 0x1000. AL is the result; AH is
   what the original leaves there (low word of i*9, owner >> 6, or the last tested word's bit). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_8995;
extern u16 FAR * volatile FAR g_8a09;
extern u8 FAR * FAR s_117a[];
extern int FN f_1379_0043();
u16 FN x_6c74_2e8e(int i)
{
  u8 own;
  int x, y, k;
  u16 acc = 0, w = 0;
  if (g_8995[i * 9 + 2] == 0xff) return (u16)(i * 9) & 0xff00;
  own = g_8995[i * 9 + 2];
  if (s_117a[own][0x3f] != 0) return ((u16)own << 2) & 0xff00;
  x = f_1379_0043(*(int FAR*)(g_8995 + i * 9 + 4));
  y = *(int FAR*)(g_8995 + i * 9 + 6);
  for (k = 0; k < 4; k++) {
    w = *(u16 FAR*)((u8 FAR*)g_8a09 + y * 0x128 + (x + k) * 2 - 4) & 0x1000;
    acc |= w;
  }
  return (w & 0xff00) | (acc == 0);
}
